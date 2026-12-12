import Foundation

/// Gridlines, outer border, and separator line for one header or footer region of a table,
/// with an optional name.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.TableStyleCollection.HeaderFooterStrokeStyle
/// for full documentation.
// MARK: - StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema
public struct StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema: Codable, Hashable, Equatable, Sendable {
    public var name: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var properties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema
    public let typeIdentifier: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchemaTypeIdentifier?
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

    public init(name: String?, presetIdentifier: String?, properties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema, typeIdentifier: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchemaTypeIdentifier?, version: String?) {
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.properties = properties
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema convenience initializers and mutators

public extension StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema.self, from: data)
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
        properties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema? = nil,
        typeIdentifier: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema {
        return StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema(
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
