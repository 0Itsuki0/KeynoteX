import Foundation

/// A preset for shapes, text boxes, lines, and connection lines.
///
/// It covers fill, border, opacity, shadow, reflection, and the default layout of the text
/// inside.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.ShapeStyle
/// for full documentation.
// MARK: - StylesheetShapeStyleSchema
public struct StylesheetShapeStyleSchema: Codable, Hashable, Equatable, Sendable {
    /// The name of the style as shown in Keynote. It's absent for styles that have no name.
    public var name: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The properties that make up the style. When a `preset_identifier` is present, the entry
    /// is only a reference and carries no property values; otherwise, this is the style's
    /// complete set of resolved properties.
    @Indirect public var properties: StylesheetShapeStyleShapePropertiesSchema
    public let typeIdentifier: StylesheetShapeStyleSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case name = "name"
        case presetIdentifier = "preset_identifier"
        case properties = "properties"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(name: String?, presetIdentifier: String?, properties: StylesheetShapeStyleShapePropertiesSchema, typeIdentifier: StylesheetShapeStyleSchemaTypeIdentifier?, version: String?) {
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.properties = properties
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetShapeStyleSchema convenience initializers and mutators

public extension StylesheetShapeStyleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetShapeStyleSchema.self, from: data)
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
        name: String?? = nil,
        presetIdentifier: String?? = nil,
        properties: StylesheetShapeStyleShapePropertiesSchema? = nil,
        typeIdentifier: StylesheetShapeStyleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetShapeStyleSchema {
        return StylesheetShapeStyleSchema(
            name: name ?? self.name,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            properties: properties ?? self.properties,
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
