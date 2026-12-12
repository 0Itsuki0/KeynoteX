import Foundation

/// Cell styling for one region of a table, with an optional name.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.TableStyleCollection.CellStyle
/// for full documentation.
///
/// The cell styling for the group rows of a categorized table at grouping depth 1.
///
/// The cell styling for the group rows of a categorized table at grouping depth 2.
///
/// The cell styling for the group rows of a categorized table at grouping depth 3.
///
/// The cell styling for the group rows of a categorized table at grouping depth 4.
///
/// The cell styling for the group rows of a categorized table at grouping depth 5.
///
/// The cell styling for the row of captions naming a group's summary values, at grouping
/// depth 1.
///
/// The cell styling for the row of captions naming a group's summary values, at grouping
/// depth 2.
///
/// The cell styling for the row of captions naming a group's summary values, at grouping
/// depth 3.
///
/// The cell styling for the row of captions naming a group's summary values, at grouping
/// depth 4.
///
/// The cell styling for the row of captions naming a group's summary values, at grouping
/// depth 5.
///
/// The cell styling for the subtotal columns in the body of a pivot table.
///
/// The cell styling for the subtotal rows in the body of a pivot table.
///
/// The cell styling for the header column cells that label a pivot table's subtotal rows.
// MARK: - StylesheetTableStyleCollectionCellStyleSchema
public struct StylesheetTableStyleCollectionCellStyleSchema: Codable, Hashable, Equatable, Sendable {
    public var name: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var properties: TableCellPropertiesSchema
    public var typeIdentifier: StylesheetTableStyleCollectionCellStyleSchemaTypeIdentifier?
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

    public init(name: String?, presetIdentifier: String?, properties: TableCellPropertiesSchema, typeIdentifier: StylesheetTableStyleCollectionCellStyleSchemaTypeIdentifier?, version: String?) {
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.properties = properties
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetTableStyleCollectionCellStyleSchema convenience initializers and mutators

public extension StylesheetTableStyleCollectionCellStyleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetTableStyleCollectionCellStyleSchema.self, from: data)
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
        properties: TableCellPropertiesSchema? = nil,
        typeIdentifier: StylesheetTableStyleCollectionCellStyleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetTableStyleCollectionCellStyleSchema {
        return StylesheetTableStyleCollectionCellStyleSchema(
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
