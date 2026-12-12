import Foundation

/// The object's caption, which Keynote always places below the object. If a caption is off,
/// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
/// mean the caption shows.
///
/// Styled text that the reader uses as a title or caption on an object.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Label for full
/// documentation.
///
/// The object's title.
// MARK: - LabelSchema
public struct LabelSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the title or caption is visible. Defaults to `true`; when `false`, the title or
    /// caption is hidden but its text and styling are preserved.
    public var isVisible: Bool?
    /// The layout overrides, such as insets and columns, for the label's text. If it's absent,
    /// the theme's text layout settings are used.
    @Indirect public var layoutProperties: LayoutPropertiesSchema?
    /// The paragraph-level style, such as alignment and spacing, for the label's text. If it's
    /// absent, the theme's paragraph style is used.
    @Indirect public var paragraphProperties: ParagraphPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The text of the title or caption.
    @Indirect public var text: TextSchema?
    public let typeIdentifier: LabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case isVisible = "is_visible"
        case layoutProperties = "layout_properties"
        case paragraphProperties = "paragraph_properties"
        case presetIdentifier = "preset_identifier"
        case text = "text"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(isVisible: Bool?, layoutProperties: LayoutPropertiesSchema?, paragraphProperties: ParagraphPropertiesSchema?, presetIdentifier: String?, text: TextSchema?, typeIdentifier: LabelSchemaTypeIdentifier?, version: String?) {
        self.isVisible = isVisible
        self.layoutProperties = layoutProperties
        self.paragraphProperties = paragraphProperties
        self.presetIdentifier = presetIdentifier
        self.text = text
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: LabelSchema convenience initializers and mutators

public extension LabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(LabelSchema.self, from: data)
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
        isVisible: Bool?? = nil,
        layoutProperties: LayoutPropertiesSchema?? = nil,
        paragraphProperties: ParagraphPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        text: TextSchema?? = nil,
        typeIdentifier: LabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> LabelSchema {
        return LabelSchema(
            isVisible: isVisible ?? self.isVisible,
            layoutProperties: layoutProperties ?? self.layoutProperties,
            paragraphProperties: paragraphProperties ?? self.paragraphProperties,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            text: text ?? self.text,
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
