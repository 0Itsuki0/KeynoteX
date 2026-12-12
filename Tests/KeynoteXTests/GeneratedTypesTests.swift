import Foundation
import Testing
@testable import KeynoteX

/// Checks the generated types and `@Indirect` (see README "Build time issue").
struct GeneratedTypesTests {
    private func encode(_ value: some Encodable) throws -> String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        return String(decoding: try encoder.encode(value), as: UTF8.self)
    }

    private func decode<T: Decodable>(_ type: T.Type, _ json: String) throws -> T {
        try JSONDecoder().decode(type, from: Data(json.utf8))
    }

    // MARK: - Self-referencing type (TableSchema → TableTransformationInfoSchema → TableSchema)

    private let nestedTableJSON = #"{"identifier":"t1","number_of_columns":2,"number_of_rows":3,"transformation":{"base_table":{"identifier":"t0","number_of_columns":1,"number_of_rows":1}}}"#

    @Test func recursiveTypeRoundTripsUnchanged() throws {
        let table = try decode(TableSchema.self, nestedTableJSON)
        #expect(try encode(table) == nestedTableJSON)
    }

    @Test func recursiveTypeEqualityAndHash() throws {
        let a = try decode(TableSchema.self, nestedTableJSON)
        let b = try decode(TableSchema.self, try encode(a))
        #expect(a == b)
        #expect(a.hashValue == b.hashValue)
    }

    @Test func mutatingACopyLeavesTheOriginalUnchanged() throws {
        let original = try decode(TableSchema.self, nestedTableJSON)
        var copy = original
        copy.transformation?.baseTable?.identifier = "changed"
        #expect(original.transformation?.baseTable?.identifier == "t0")
        #expect(copy.transformation?.baseTable?.identifier == "changed")
        #expect(original != copy)
    }

    // MARK: - Optional @Indirect

    @Test func missingOptionalKeyDecodesToNilAndStaysOmitted() throws {
        let json = #"{"number_of_columns":1,"number_of_rows":1,"transformation":{}}"#
        let table = try decode(TableSchema.self, json)
        #expect(table.transformation?.baseTable == nil)
        #expect(try encode(table) == json)
    }

    // MARK: - Non-optional @Indirect (ColorSchema.rgba)

    private let colorJSON = #"{"rgba":{"alpha":1,"blue":0.5,"green":0.25,"red":0}}"#

    @Test func nonOptionalIndirectRoundTripsUnchanged() throws {
        let color = try decode(ColorSchema.self, colorJSON)
        #expect(try encode(color) == colorJSON)
    }

    @Test func missingRequiredIndirectKeyThrows() {
        #expect(throws: DecodingError.self) {
            try decode(ColorSchema.self, "{}")
        }
    }

    @Test func mutatingNestedIndirectValueLeavesTheOriginalUnchanged() throws {
        let original = try decode(ColorSchema.self, colorJSON)
        var copy = original
        copy.rgba.red = 1
        #expect(original.rgba.red == 0)
        #expect(copy.rgba.red == 1)
    }

    // MARK: - Layout and Sendable

    @Test func nestedStructsAreStoredOutOfLine() {
        // Stored inline these were ~1 MB per value (CanvasObjectSchema: 979,680 bytes).
        #expect(MemoryLayout<CanvasObjectSchema>.size < 1_024)
        #expect(MemoryLayout<ChartSchema>.size < 1_024)
        #expect(MemoryLayout<TableSchema>.size < 1_024)
    }

    @Test func generatedTypesAreSendable() throws {
        func requireSendable<T: Sendable>(_: T) {}
        requireSendable(try decode(TableSchema.self, nestedTableJSON))
        requireSendable(try decode(ColorSchema.self, colorJSON))
    }
}
