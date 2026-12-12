import Foundation

/// A paragraph of text.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Paragraph for full
/// documentation.
// MARK: - ParagraphSchema
public struct ParagraphSchema: Codable, Hashable, Equatable, Sendable {
    /// The break that ends the paragraph. By default, paragraphs are separated by a normal
    /// paragraph break.
    public var breakType: ParagraphBreakTypeSchema?
    /// The ordered contents of the paragraph: text runs, inline objects, and links. The break
    /// that ends the paragraph isn't included, and the property is omitted for an empty
    /// paragraph.
    public var contents: [ParagraphConstituentSchema]?
    /// The zero-based list level of the paragraph, where `0` is the top level; if it's absent,
    /// the level is 0. The level selects which entry of the list style's `ListProperties.levels`
    /// supplies the indent and the label. Levels outside the range `0` through 8 are adjusted to
    /// the nearest supported level rather than rejected.
    public var listLevel: Int?
    /// The number at which list numbering restarts for this paragraph. If it's omitted or 0,
    /// numbering continues from the preceding list item. Values above 4294967295 are clamped.
    public var listStart: Int?
    /// The list properties for this paragraph. When `preset_identifier` is set, the paragraph
    /// inherits from a stylesheet list style; otherwise, the properties are given here. If
    /// `list_style` is absent, the paragraph keeps the list style already in effect (the
    /// preceding paragraph's, or the one the containing text starts with), so ending a list
    /// takes an explicit list style whose levels carry no label.
    @Indirect public var listStyle: ListPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The paragraph properties for this paragraph. When `preset_identifier` is set, the
    /// paragraph inherits from a stylesheet paragraph style; otherwise, the properties are given
    /// here.
    @Indirect public var style: ParagraphPropertiesSchema?
    public let typeIdentifier: ParagraphSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The writing direction of the paragraph, used only when the paragraph style leaves the
    /// direction natural. A direction on the paragraph style takes precedence, and the
    /// document's direction applies when neither sets one.
    public var writingDirection: WritingDirectionTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case breakType = "break_type"
        case contents = "contents"
        case listLevel = "list_level"
        case listStart = "list_start"
        case listStyle = "list_style"
        case presetIdentifier = "preset_identifier"
        case style = "style"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case writingDirection = "writing_direction"
    }

    public init(breakType: ParagraphBreakTypeSchema?, contents: [ParagraphConstituentSchema]?, listLevel: Int?, listStart: Int?, listStyle: ListPropertiesSchema?, presetIdentifier: String?, style: ParagraphPropertiesSchema?, typeIdentifier: ParagraphSchemaTypeIdentifier?, version: String?, writingDirection: WritingDirectionTypeSchema?) {
        self.breakType = breakType
        self.contents = contents
        self.listLevel = listLevel
        self.listStart = listStart
        self.listStyle = listStyle
        self.presetIdentifier = presetIdentifier
        self.style = style
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.writingDirection = writingDirection
    }
}

// MARK: ParagraphSchema convenience initializers and mutators

public extension ParagraphSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ParagraphSchema.self, from: data)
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
        breakType: ParagraphBreakTypeSchema?? = nil,
        contents: [ParagraphConstituentSchema]?? = nil,
        listLevel: Int?? = nil,
        listStart: Int?? = nil,
        listStyle: ListPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        style: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: ParagraphSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        writingDirection: WritingDirectionTypeSchema?? = nil
    ) -> ParagraphSchema {
        return ParagraphSchema(
            breakType: breakType ?? self.breakType,
            contents: contents ?? self.contents,
            listLevel: listLevel ?? self.listLevel,
            listStart: listStart ?? self.listStart,
            listStyle: listStyle ?? self.listStyle,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            style: style ?? self.style,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            writingDirection: writingDirection ?? self.writingDirection
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
