import Foundation

/// The list properties for this paragraph. When `preset_identifier` is set, the paragraph
/// inherits from a stylesheet list style; otherwise, the properties are given here. If
/// `list_style` is absent, the paragraph keeps the list style already in effect (the
/// preceding paragraph's, or the one the containing text starts with), so ending a list
/// takes an explicit list style whose levels carry no label.
///
/// The properties of a list style.
///
/// A `preset_identifier` here is matched against the document stylesheet's list styles
/// before the presets in `presets.json`, and an identifier that matches neither is silently
/// ignored, so `levels` must be written here for a label to be drawn. An omitted
/// `font_color`, `font_name`, `shadow`, or `writing_direction` follows the paragraph's text
/// styling, and a `null` clears it instead.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListProperties for
/// full documentation.
///
/// The properties that make up the style. When a `preset_identifier` is present, the entry
/// is only a reference and carries no property values; otherwise, this is the style's
/// complete set of resolved properties.
// MARK: - ListPropertiesSchema
public struct ListPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var fontColor: ColorSchema?
    public var fontName: String?
    public var levels: [ListLevelTypeSchema]?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var shadow: Shadow?
    public var typeIdentifier: ListPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var writingDirection: WritingDirectionTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case fontColor = "font_color"
        case fontName = "font_name"
        case levels = "levels"
        case presetIdentifier = "preset_identifier"
        case shadow = "shadow"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case writingDirection = "writing_direction"
    }

    public init(fontColor: ColorSchema?, fontName: String?, levels: [ListLevelTypeSchema]?, presetIdentifier: String?, shadow: Shadow?, typeIdentifier: ListPropertiesSchemaTypeIdentifier?, version: String?, writingDirection: WritingDirectionTypeSchema?) {
        self.fontColor = fontColor
        self.fontName = fontName
        self.levels = levels
        self.presetIdentifier = presetIdentifier
        self.shadow = shadow
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.writingDirection = writingDirection
    }
}

// MARK: ListPropertiesSchema convenience initializers and mutators

public extension ListPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListPropertiesSchema.self, from: data)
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
        fontColor: ColorSchema?? = nil,
        fontName: String?? = nil,
        levels: [ListLevelTypeSchema]?? = nil,
        presetIdentifier: String?? = nil,
        shadow: Shadow?? = nil,
        typeIdentifier: ListPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        writingDirection: WritingDirectionTypeSchema?? = nil
    ) -> ListPropertiesSchema {
        return ListPropertiesSchema(
            fontColor: fontColor ?? self.fontColor,
            fontName: fontName ?? self.fontName,
            levels: levels ?? self.levels,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            shadow: shadow ?? self.shadow,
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
