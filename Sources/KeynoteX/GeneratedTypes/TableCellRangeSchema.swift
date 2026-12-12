import Foundation

/// A rectangular range of cells in a table.
///
/// It's addressed by row and column IDs, so it stays stable across structural edits. It's
/// defined so that future versions can add other ways to address a range. Fields that use it
/// include `Table.merges` (visually combined cells) and `Table.Cell.spill_range` (the range
/// a spilling formula populates).
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellRange for
/// full documentation.
///
/// A range addressed by the row ID and column ID of its top-left and bottom-right cells.
// MARK: - TableCellRangeSchema
public struct TableCellRangeSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var rowColumnIDRange: TableCellRangeRowColumnIDRangeSchema
    public let typeIdentifier: TableCellRangeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case rowColumnIDRange = "row_column_id_range"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, rowColumnIDRange: TableCellRangeRowColumnIDRangeSchema, typeIdentifier: TableCellRangeSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.rowColumnIDRange = rowColumnIDRange
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellRangeSchema convenience initializers and mutators

public extension TableCellRangeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellRangeSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        rowColumnIDRange: TableCellRangeRowColumnIDRangeSchema? = nil,
        typeIdentifier: TableCellRangeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellRangeSchema {
        return TableCellRangeSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rowColumnIDRange: rowColumnIDRange ?? self.rowColumnIDRange,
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
