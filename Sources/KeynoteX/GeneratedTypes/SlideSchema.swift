import Foundation

/// A slide in a presentation.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Slide for full
/// documentation.
// MARK: - SlideSchema
public struct SlideSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var background: SlideBackgroundSchema?
    /// The objects on the slide, ordered back to front, with the first one farthest back. This
    /// list includes objects that belong to the slide's layout, with `SlideObject.source_kind`
    /// set to `layout`, only when that layout sets
    /// `SlideLayout.slide_objects_layer_with_layout`; otherwise, this list doesn't include those
    /// objects, and the slide draws them behind everything in this list.
    public var contents: [SlideObjectSchema]?
    /// The slide's indentation level in the slide navigator, on a scale of `1` to `6`. A slide
    /// indented deeper than the one before it becomes its child. Keynote clamps rather than
    /// rejects a depth more than `6` or more than one level below the preceding slide, and the
    /// first slide is always at the top level. The default indentation level is `1`.
    public var depth: Int?
    /// The slide's identifier, which a link can use to point at the slide. Keynote writes a UUID
    /// string to this value; opening a presentation gives every slide a fresh identifier, so a
    /// value you supply for this identifier isn't kept.
    public var identifier: String?
    /// The slide layout of the slide. Keynote matches this value against each layout's
    /// `SlideLayout.identifier`, then its `SlideLayout.name`. If nothing matches, it uses the
    /// theme's first layout and reports a warning; if it's absent, it uses the first layout.
    public var layout: String?
    /// The slide's presenter notes contains only text. Keynote removes inline objects with a
    /// warning, except for connection lines and non-table objects with an identifier, which
    /// prevent the document from loading. Image bullets whose image is missing and inline
    /// objects that aren't importable also halt loading, in contrast to slides, where they
    /// merely remove the text box. A paragraph that lacks a `Paragraph.style` defaults to the
    /// theme's Presenter Notes style, or the presentation's custom style if previously
    /// overridden, and Keynote omits `Paragraph.style` for paragraphs that already use the
    /// presentation's Presenter Notes style.
    @Indirect public var note: TextSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: SlideSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case background = "background"
        case contents = "contents"
        case depth = "depth"
        case identifier = "identifier"
        case layout = "layout"
        case note = "note"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(background: SlideBackgroundSchema?, contents: [SlideObjectSchema]?, depth: Int?, identifier: String?, layout: String?, note: TextSchema?, presetIdentifier: String?, typeIdentifier: SlideSchemaTypeIdentifier?, version: String?) {
        self.background = background
        self.contents = contents
        self.depth = depth
        self.identifier = identifier
        self.layout = layout
        self.note = note
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: SlideSchema convenience initializers and mutators

public extension SlideSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideSchema.self, from: data)
    }

    init(_ json: String, using encoding: String.Encoding = .utf8) throws {
        guard let data = json.data(using: encoding) else {
            throw NSError(domain: "JSONDecoding", code: 0, userInfo: nil)
        }
        try self.init(data: data)
    }

    init(fromURL url: URL) throws {
        try self.init(data: try Data(contentsOf: url))
    }

    func with(
        background: SlideBackgroundSchema?? = nil,
        contents: [SlideObjectSchema]?? = nil,
        depth: Int?? = nil,
        identifier: String?? = nil,
        layout: String?? = nil,
        note: TextSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: SlideSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> SlideSchema {
        return SlideSchema(
            background: background ?? self.background,
            contents: contents ?? self.contents,
            depth: depth ?? self.depth,
            identifier: identifier ?? self.identifier,
            layout: layout ?? self.layout,
            note: note ?? self.note,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
