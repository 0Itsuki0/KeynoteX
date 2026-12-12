import Foundation

/// The properties that make up the style. When a `preset_identifier` is present, the entry
/// is only a reference and carries no property values; otherwise, this is the style's
/// complete set of resolved properties.
///
/// The appearance that a media style applies.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.MediaStyle.MediaProperties
/// for full documentation.
// MARK: - StylesheetMediaStyleMediaPropertiesSchema
public struct StylesheetMediaStyleMediaPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var reflection: ReflectionSchema?
    public var shadow: Shadow?
    public var stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?
    public var typeIdentifier: StylesheetMediaStyleMediaPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case shadow = "shadow"
        case stroke = "stroke"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(opacity: Double?, presetIdentifier: String?, reflection: ReflectionSchema?, shadow: Shadow?, stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?, typeIdentifier: StylesheetMediaStyleMediaPropertiesSchemaTypeIdentifier?, version: String?) {
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.shadow = shadow
        self.stroke = stroke
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetMediaStyleMediaPropertiesSchema convenience initializers and mutators

public extension StylesheetMediaStyleMediaPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetMediaStyleMediaPropertiesSchema.self, from: data)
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
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        shadow: Shadow?? = nil,
        stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?? = nil,
        typeIdentifier: StylesheetMediaStyleMediaPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetMediaStyleMediaPropertiesSchema {
        return StylesheetMediaStyleMediaPropertiesSchema(
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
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
