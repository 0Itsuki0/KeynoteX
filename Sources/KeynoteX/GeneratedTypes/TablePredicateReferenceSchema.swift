import Foundation

/// A reference to a single cell, used as a predicate's comparison operand.
///
/// It addresses the cell by row and column ID, so the reference stays stable across
/// structural edits. Range references aren't supported here; predicate operands are always
/// single scalar values.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate.Reference
/// for full documentation.
// MARK: - TablePredicateReferenceSchema
public struct TablePredicateReferenceSchema: Codable, Hashable, Equatable, Sendable {
    /// The column ID of the referenced cell. It must match a
    /// `Table.ColumnHeader.column_identifier` in the referenced table.
    public var columnIdentifier: String
    /// Whether the column reference is absolute. It's `true` if the original notation pinned the
    /// column (for example, `$A1`), and `false` if the column is relative (`A1`).
    public var isColumnAbsolute: Bool?
    /// Whether the row reference is absolute. It's `true` if the original notation pinned the
    /// row (for example, `A$1`), and `false` if the row is relative (`A1`).
    public var isRowAbsolute: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The row ID of the referenced cell. It must match a `Table.Row.row_identifier` in this
    /// table or, for a cross-table reference, in the table identified by `table_identifier`.
    public var rowIdentifier: String
    /// The identifier of another table, for a cross-table reference. It matches the
    /// `Table.identifier` of that table. Omit it for a reference within the same table.
    public var tableIdentifier: String?
    public let typeIdentifier: TablePredicateReferenceSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case columnIdentifier = "column_identifier"
        case isColumnAbsolute = "is_column_absolute"
        case isRowAbsolute = "is_row_absolute"
        case presetIdentifier = "preset_identifier"
        case rowIdentifier = "row_identifier"
        case tableIdentifier = "table_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(columnIdentifier: String, isColumnAbsolute: Bool?, isRowAbsolute: Bool?, presetIdentifier: String?, rowIdentifier: String, tableIdentifier: String?, typeIdentifier: TablePredicateReferenceSchemaTypeIdentifier?, version: String?) {
        self.columnIdentifier = columnIdentifier
        self.isColumnAbsolute = isColumnAbsolute
        self.isRowAbsolute = isRowAbsolute
        self.presetIdentifier = presetIdentifier
        self.rowIdentifier = rowIdentifier
        self.tableIdentifier = tableIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TablePredicateReferenceSchema convenience initializers and mutators

public extension TablePredicateReferenceSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TablePredicateReferenceSchema.self, from: data)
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
        columnIdentifier: String? = nil,
        isColumnAbsolute: Bool?? = nil,
        isRowAbsolute: Bool?? = nil,
        presetIdentifier: String?? = nil,
        rowIdentifier: String? = nil,
        tableIdentifier: String?? = nil,
        typeIdentifier: TablePredicateReferenceSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TablePredicateReferenceSchema {
        return TablePredicateReferenceSchema(
            columnIdentifier: columnIdentifier ?? self.columnIdentifier,
            isColumnAbsolute: isColumnAbsolute ?? self.isColumnAbsolute,
            isRowAbsolute: isRowAbsolute ?? self.isRowAbsolute,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rowIdentifier: rowIdentifier ?? self.rowIdentifier,
            tableIdentifier: tableIdentifier ?? self.tableIdentifier,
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
