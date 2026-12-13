#  (WIP) KeynoteX

A Package built on top of Apple's [Keynote Interchange Format](https://developer.apple.com/documentation/keynoteinterchangeformat),
providing Swift interfaces for working with Keynote presentation using this Keynote Interchange Format.

A `.keyx` file is a ZIP archive. At its top level, it contains up to three JSON files and a directory of media:


![A diagram of a document named MyPresentation.keyx. The document contains three JSON files, main.json, manifest.json, and presets.json, followed by a directory named Data that contains an image file named photo.jpg.](https://developer.apple.com/tutorials/images/com.apple.KeynoteInterchangeFormat/understanding-keynote-interchange-format-structure-01~dark@2x.png)

- `main.json`: The presentation itself: its theme, slide size, and slides. This is the only file a document requires.
- `manifest.json`: The version of Keynote Interchange Format that the document uses.
- `presets.json`: Reusable sets of properties that objects in `main.json` can adopt.
- `Data/`: Media files, such as images and movies, that objects in `main.json` refer to by name.


> The Keynote Interchange Format itself is still beta, which means both the format itself as well as this package is subject to breaking changes.


## Installation


Add the package with Swift Package Manager. In Xcode, choose **File > Add Package Dependencies…** and enter `https://github.com/0Itsuki0/KeynoteX`. Or add it to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/0Itsuki0/KeynoteX", branch: "main"),
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: ["KeynoteX"]
    ),
]
```


## Usage

For more examples, please refer to [Examples](./Examples/main.swift).



----

# Build time issue

## Summary

The generated types (`Sources/KeynoteX/Types`, 466 files from 242 schemas, quicktype 26.0.0, Swift 6.4.4) took **~5 minutes** for a clean debug build of the `KeynoteX` target. After the fix it takes **~6 seconds**.

**Root cause: Nested types** every property whose type is another generated struct was stored *inline*, so one value of the larger types contained the whole tree of nested types (~1 MB per value). For each type, the compiler generates value-witness code (copy / assign / destroy) that walks every nested field and optional. This produced hundreds of MB of machine code, and almost all of the build time went into the LLVM backend, not type-checking.

**Fix: store nested structs on the heap instead of inline.** Add a small property wrapper, `Indirect` (`Sources/KeynoteX/Indirect.swift`) and puts `@Indirect` on every stored property whose type is a generated struct, optional or not (587 properties).

**What `Indirect` is.** The name comes from Swift's `indirect` keyword for enums, which also stores a value out of line. Swift has no equivalent for struct properties, so we wrote one:

```swift
@propertyWrapper
public struct Indirect<Value> {
    private var storage: IndirectStorage<Value>   // a pointer: 8 bytes
    public init(wrappedValue: Value) { storage = IndirectStorage(wrappedValue) }
    public var wrappedValue: Value {
        get { storage.value }
        set { storage = IndirectStorage(newValue) }   // new box; the old one is never modified
    }
}

final class IndirectStorage<Value> {   // the heap box
    let value: Value
    init(_ value: Value) { self.value = value }
}
```

**How it works:**
- **Size.** The parent struct stores only a pointer to a heap-allocated box that holds the nested value. Each such property is 8 bytes inside its parent instead of the full size of the nested type, so `CanvasObjectSchema` goes from 979,680 bytes to 112. The copy / assign / destroy code the compiler generates becomes one reference-count operation per property instead of a walk over every nested field. That's what removes the hundreds of MB of machine code.
- **Value semantics are kept.** Copying a parent copies the pointer, so both copies share one box. A box is never modified: setting the property creates a new box. Changing one copy therefore never affects the other, and the types behave exactly like plain structs. Even `copy.rgba.red = 1` reads the value, changes it, and stores it in a new box.
- **`Sendable` is checked, not `@unchecked`.** The box is a `final class` with a single `let`, so the compiler can prove it's `Sendable` whenever `Value` is.
- **The other conformances forward to the wrapped value.** `Equatable`, `Hashable`, `Decodable` and `Encodable` all use the value inside the box, so `==`, hashing and JSON are the same as without the wrapper. Two extra overloads on `KeyedDecodingContainer` / `KeyedEncodingContainer` make an optional `@Indirect` property behave like a plain optional: a missing key decodes to `nil`, and `nil` is left out when encoding.
- **Arrays and dictionaries don't need it.** `Array` and `Dictionary` already keep their elements in a heap buffer: the property itself is one 8-byte pointer however large the elements are (`children: [CanvasObjectSchema]` adds 8 bytes to `GroupSchema`). Copying the parent only bumps the buffer's reference count, and elements are copied later only if one copy is changed. So the compiler never generates element-copy code inside the parent's copy code, and wrapping them in `Indirect` would only add a second box. `@Indirect` is applied only to properties typed `Name` or `Name?`, not `[Name]` or `[String: Name]`.
- **Code that uses the types doesn't change.** Because it's a property wrapper, the property's type is unchanged (`chart: ChartSchema?`), and reads and writes look the same.

**Cost:** one heap allocation per nested value, and a new allocation each time such a property is set.

Example: `CanvasObjectSchema` (excerpt).

Before: each nested struct is stored inline. `MemoryLayout<CanvasObjectSchema>.size` = **979,680 bytes**.

```swift
public struct CanvasObjectSchema: Codable, Hashable, Equatable, Sendable {
    public var audio: AudioSchema?
    public var chart: ChartSchema?               // ChartSchema alone is 912,016 bytes, stored inline
    public var connectionLine: ConnectionLineSchema?
    public var group: GroupSchema?
    public var image: ImageSchema?
    public var movie: MovieSchema?
    public var shape: ShapeSchema?
    @Indirect public var table: TableSchema?     // only the self-referencing type was boxed
    public var textbox: TextboxSchema?
    public var presetIdentifier: String?
    public var typeIdentifier: CanvasObjectSchemaTypeIdentifier?
    public var version: String?
}
```

After: each nested struct is stored behind an 8-byte box. `MemoryLayout<CanvasObjectSchema>.size` = **112 bytes**.

```swift
public struct CanvasObjectSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var audio: AudioSchema?
    @Indirect public var chart: ChartSchema?
    @Indirect public var connectionLine: ConnectionLineSchema?
    @Indirect public var group: GroupSchema?
    @Indirect public var image: ImageSchema?
    @Indirect public var movie: MovieSchema?
    @Indirect public var shape: ShapeSchema?
    @Indirect public var table: TableSchema?
    @Indirect public var textbox: TextboxSchema?
    public var presetIdentifier: String?                          // String: already heap-backed
    public var typeIdentifier: CanvasObjectSchemaTypeIdentifier?  // enum: small, unchanged
    public var version: String?
}
```

Use side: Code that uses these types doesn't change: `object.table?.identifier = "t1"` reads and writes the same way.

## Everything tried

**Timed in terminal:** wall-clock time (how long you wait) of `swift build --target KeynoteX`. Debug, arm64 only, clean build folder, `KeynoteX` library target only. Measured with `/usr/bin/time`, run on a separate copy of the package per variant.

**Run by hand, not timed:** built by hand. These builds weren't timed exactly; the result is what was observed. The slow version took over 10 minutes in Xcode. Xcode can take longer than the terminal on the same code: it may build the whole scheme (`Examples`, tests), build for more architectures depending on the destination, and index in the background.

| Variant | Result | Measured | Solved? |
|---|---|---|---|
| Baseline: `var`, nested structs stored inline, `@Indirect` only on the 2 `TableSchema` properties | **307 s** (first run: 475 s, other activity not controlled) | Timed in terminal | – |
| Remove the 2 `@Indirect` properties entirely | No improvement | Run by hand, not timed | No |
| Remove the `KeyedDecodingContainer` / `KeyedEncodingContainer` overloads in `Indirect.swift` | 1,120 s, **unreliable** (ran alongside other builds) | Timed in terminal | Inconclusive |
| Remove `Hashable`, `Equatable`, `Sendable` from all types | Not finished after ~10 min | Run by hand, not timed | No |
| Same, plus explicit `init(from:)` / `encode(to:)` for all 198 structs (no synthesized `Codable`) | Not finished after ~10 min | Run by hand, not timed | No |
| All generated types in one file (28,645 lines) | Not finished after ~10 min | Run by hand, not timed | No |
| Every `var` → `let` | 258 s | Timed in terminal | No |
| `-warn-long-function-bodies=200` / `-warn-long-expression-type-checking=200` | Nothing reported, so type-checking isn't the problem | Run by hand | No (diagnostic only) |
| **Fix:** `@Indirect` on every struct-typed property (587), no `nonisolated` | **12 s** (copy), **6 s** (actual regenerated sources) | Timed in terminal | **Yes** |

## Diagnosis

**Per-stage compiler stats** (`-Xswiftc -stats-output-dir`, from the 307 s build). Times are **summed over 21 jobs running in parallel, not elapsed time**; that's why the total (~19 min) exceeds the 307 s build.

| Stage | Time |
|---|---|
| SIL-and-LLVM-processing | 1,140.2 s |
| IRGen | 80.8 s |
| SILGen | 12.5 s |
| Type checking (perform-sema) | ~9 s |
| SIL optimization | 1.6 s |

**IR size per job.** Each job compiles a batch of ~40–100 files and is **named after the batch's first file only**. The name says nothing about which file is expensive: `Indirect.swift` compiles to 31 KB. "Wall" is each job's own duration; jobs overlap, so the longest one (299.9 s) is roughly the whole 307 s build. "Heaviest compiled files" lists each file's **compiled output (`.o`) size, not its source size**. The sources are only 4–18 KB (99–369 lines), for example `ParagraphConstituentSchema.swift` is 99 lines and compiles to 119.5 MB. The files are attributed from the sorted file order and each file's `.o` size, because the compiler doesn't record batch membership. Batch boundaries are therefore approximate.

| Job (named after first file) | Wall | IR instructions | Object bytes | Heaviest compiled files (`.o` size) |
|---|---|---|---|---|
| `Indirect.swift` batch | 299.9 s | 99.5 M | 209.9 MB | `CanvasObjectSchema` 110.4 MB, `CategoryComparisonChartSchema` 73.1 MB |
| `ChartCommonSchema.swift` batch | 258.8 s | 88.0 M | 186.1 MB | `ChartCommonSchema` 87.6 MB, `ChartSchema` 86.3 MB |
| `ListLevelTypeSchemaTypeIdentifier.swift` batch | 215.9 s | 65.0 M | 130.1 MB | `ParagraphConstituentSchema` 119.5 MB |
| `SlideBackgroundSchemaTypeIdentifier.swift` batch | 186.4 s | 55.7 M | 121.4 MB | `SlideObjectSchema` 100.3 MB |
| next largest (`ConnectionLineEndAnchorMagnetSchemaClass.swift` batch) | 32.3 s | 7.2 M | 15.1 MB | `CorrelationChartSchema` 12.3 MB |

**Largest object files** (the linked `KeynoteX.o` was 585.2 MB):

| File | Size |
|---|---|
| `ParagraphConstituentSchema.o` | 119.5 MB |
| `CanvasObjectSchema.o` | 110.4 MB |
| `SlideObjectSchema.o` | 100.3 MB |
| `ChartCommonSchema.o` | 87.6 MB |
| `ChartSchema.o` | 86.3 MB |
| `CategoryComparisonChartSchema.o` | 73.1 MB |
| `CorrelationChartSchema.o` | 12.3 MB |

**Largest functions in `CanvasObjectSchema.o`** (107.7 MB of code in total). These are value witnesses, not `Codable` / `Hashable` / `Equatable` code.

| Function | Size |
|---|---|
| `assignWithCopy for CanvasObjectSchema` | 53.0 MB |
| `assignWithTake for CanvasObjectSchema` | 6.8 MB |
| `initializeWithCopy for CanvasObjectSchema` | 6.6 MB |
| `outlined init with copy of ChartSchema` / `ChartSchema?` / `ChartSchema??` | ~6.1 MB each |
| `outlined assign with take of ChartSchema?` | 6.3 MB |

**`MemoryLayout<T>.size`:**

| Type | Before (inline) | After (`@Indirect`) |
|---|---|---|
| `ParagraphConstituentSchema` | 986,112 | 64 |
| `SlideObjectSchema` | 979,848 | 80 |
| `CanvasObjectSchema` | 979,680 | 112 |
| `ChartCommonSchema` | 925,384 | 256 |
| `ChartSchema` | 912,016 | 248 |
| `CategoryComparisonChartSchema` | 773,216 | 200 |
| `Area3DChartSchema` | 39,336 | 168 |
| `TableSchema` | 37,728 | 264 |
| `LabelSchema` | 4,512 | 72 |

Besides build time, ~1 MB values were also a runtime risk: secondary threads have a 512 KB stack by default.

### Conclusion

**The nested schema types are simply too large.** `MemoryLayout` shows a single value of `CanvasObjectSchema`, `SlideObjectSchema`, `ParagraphConstituentSchema` or `ChartSchema` at **~1 MB**. Each one stores its whole tree of nested schema structs inline: every chart kind, label, axis, fill and so on, all the way down.

The rest of the data follows from that:
1. **Huge value witnesses.** For every type, the compiler emits code to copy, assign and destroy one value, walking every nested field and optional. For ~1 MB types that code is enormous: `assignWithCopy for CanvasObjectSchema` alone is 53 MB.
2. **Huge object files.** The six types containing the big trees produce 73–120 MB of object code each, about 585 MB in total.
3. **Time spent in the backend.** Almost all the build time is LLVM turning that code into machine code (SIL-and-LLVM-processing: 1,140 s summed over jobs). Type-checking takes ~9 s.

**Note: what drives build time is the number of non-trivial nested fields, not raw layout bytes.** The generated copy code has to handle every field that needs work when copied, such as reference-counted values (`String`, arrays) and optionals whose case must be checked. A type holding 1 MB of plain `Double`s would be copied with one memory copy and compile quickly. For these schemas, layout size and code size grow together, because the types are large precisely because they nest many such fields. That holds for these schemas, not in general.

This also explains what didn't help. Removing `Hashable` / `Equatable` / `Sendable`, writing `Codable` by hand, using `let` instead of `var`, or putting everything in one file doesn't change how big the types are, so the copy code stays the same size. Only storing the nested structs out of line (`@Indirect`) shrinks the types (979,680 → 112 bytes) and the build (307 s → 6 s).

## Consequences of the fix

**`nonisolated` was dropped from the generated types.** Swift 6.4.4 rejects a property wrapper inside a `nonisolated` struct with `'nonisolated' cannot be applied to mutable stored properties`, and marking `Indirect` itself `nonisolated` doesn't help. To keep the generated types nonisolated, the `KeynoteX` target in `Package.swift` sets `.defaultIsolation(nil)` explicitly. It's already the default, so this records the intent. Do not change it to `.defaultIsolation(MainActor.self)`: the generated types would become MainActor-isolated.

**How `Indirect` is built:**
- `IndirectStorage` is a top-level `final class` with a `let value`. It's checked `Sendable` where `Value: Sendable`, with no `@unchecked`.
- The setter swaps in a new box instead of mutating the shared one, so copies stay independent.
- `Codable` is split into separate `Decodable` and `Encodable` conformances. A single `Codable` conformance made the `KeyedDecodingContainer.decode(Indirect<T?>.Type, forKey:)` overload ambiguous.
- That overload, and the matching `encode` overload, make an optional `@Indirect` property decode a missing key as `nil` and leave out `nil` when encoding, the same as a plain optional property.

**Verified on the regenerated types:**
- `TableSchema` round-trips its nested `base_table` byte-for-byte.
- `==` and `hashValue` match after a round-trip.
- Mutating a copy leaves the original unchanged.
- A missing optional key decodes to `nil` and is left out when encoding.
- Non-optional `@Indirect` (`ColorSchema.rgba`) round-trips, and still throws `keyNotFound` when the key is missing.
- The types are accepted where `Sendable` is required.
