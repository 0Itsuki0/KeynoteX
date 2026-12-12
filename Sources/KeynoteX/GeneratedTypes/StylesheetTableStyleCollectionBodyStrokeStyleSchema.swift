import Foundation

/// Gridlines and outer borders for the body of a table, with an optional name.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.TableStyleCollection.BodyStrokeStyle
/// for full documentation.
// MARK: - StylesheetTableStyleCollectionBodyStrokeStyleSchema
public struct StylesheetTableStyleCollectionBodyStrokeStyleSchema: Codable, Hashable, Equatable, Sendable {
    public var name: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var properties: TableVisualPropertiesBodyStrokePropertiesSchema
    public let typeIdentifier: StylesheetTableStyleCollectionBodyStrokeStyleSchemaTypeIdentifier?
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

    public init(name: String?, presetIdentifier: String?, properties: TableVisualPropertiesBodyStrokePropertiesSchema, typeIdentifier: StylesheetTableStyleCollectionBodyStrokeStyleSchemaTypeIdentifier?, version: String?) {
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.properties = properties
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetTableStyleCollectionBodyStrokeStyleSchema convenience initializers and mutators

public extension StylesheetTableStyleCollectionBodyStrokeStyleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetTableStyleCollectionBodyStrokeStyleSchema.self, from: data)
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
        properties: TableVisualPropertiesBodyStrokePropertiesSchema? = nil,
        typeIdentifier: StylesheetTableStyleCollectionBodyStrokeStyleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetTableStyleCollectionBodyStrokeStyleSchema {
        return StylesheetTableStyleCollectionBodyStrokeStyleSchema(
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
