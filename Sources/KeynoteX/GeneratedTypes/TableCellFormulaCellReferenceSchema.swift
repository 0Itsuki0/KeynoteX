import Foundation

/// A reference to a single cell or a rectangular range of cells.
///
/// It's addressed by row and column ID rather than by index, so it stays stable across
/// structural edits.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell.Formula.CellReference
/// for full documentation.
// MARK: - TableCellFormulaCellReferenceSchema
public struct TableCellFormulaCellReferenceSchema: Codable, Hashable, Equatable, Sendable {
    /// The original A1-style notation, preserved for display only (for example, `A1`, `B2:D5`,
    /// or `$A$1`). It isn't used during evaluation.
    public var displayNotation: String?
    /// The column ID of the bottom-right cell of a range. Omit it for a single-cell reference.
    public var endColumnIdentifier: String?
    /// The row ID of the bottom-right cell of a range. Omit it for a single-cell reference.
    public var endRowIdentifier: String?
    /// Whether the start column reference is absolute. It's `true` if the original notation
    /// pinned the column (for example, `$A1`) and `false` for a relative reference (`A1`).
    public var isColumnAbsolute: Bool?
    /// Whether the end column reference of a range is absolute. It's only meaningful when
    /// `end_column_identifier` is set.
    public var isEndColumnAbsolute: Bool?
    /// Whether the end row reference of a range is absolute. It's only meaningful when
    /// `end_row_identifier` is set.
    public var isEndRowAbsolute: Bool?
    /// Whether the start row reference is absolute. It's `true` if the original notation pinned
    /// the row (for example, `A$1`) and `false` for a relative reference (`A1`).
    public var isRowAbsolute: Bool?
    /// The placeholder token in the expression that this reference fills in, of the form
    /// `{refN}` (for example, `{ref0}` or `{ref1}`).
    public var placeholder: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The column ID of a single cell, or of the top-left cell of a range. It must match a
    /// `Table.ColumnHeader.column_identifier` in the referenced table.
    public var startColumnIdentifier: String
    /// The row ID of a single cell, or of the top-left cell of a range. It must match a
    /// `Table.Row.row_identifier` in this table or, for a cross-table reference, in the table
    /// identified by `table_identifier`.
    public var startRowIdentifier: String
    /// The identifier of another table, for a cross-table reference. It matches the
    /// `Table.identifier` of that table. Omit it for a reference within the same table. An
    /// example in A1 notation is `Table 2::A1`.
    public var tableIdentifier: String?
    public var typeIdentifier: TableCellFormulaCellReferenceSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case displayNotation = "display_notation"
        case endColumnIdentifier = "end_column_identifier"
        case endRowIdentifier = "end_row_identifier"
        case isColumnAbsolute = "is_column_absolute"
        case isEndColumnAbsolute = "is_end_column_absolute"
        case isEndRowAbsolute = "is_end_row_absolute"
        case isRowAbsolute = "is_row_absolute"
        case placeholder = "placeholder"
        case presetIdentifier = "preset_identifier"
        case startColumnIdentifier = "start_column_identifier"
        case startRowIdentifier = "start_row_identifier"
        case tableIdentifier = "table_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(displayNotation: String?, endColumnIdentifier: String?, endRowIdentifier: String?, isColumnAbsolute: Bool?, isEndColumnAbsolute: Bool?, isEndRowAbsolute: Bool?, isRowAbsolute: Bool?, placeholder: String, presetIdentifier: String?, startColumnIdentifier: String, startRowIdentifier: String, tableIdentifier: String?, typeIdentifier: TableCellFormulaCellReferenceSchemaTypeIdentifier?, version: String?) {
        self.displayNotation = displayNotation
        self.endColumnIdentifier = endColumnIdentifier
        self.endRowIdentifier = endRowIdentifier
        self.isColumnAbsolute = isColumnAbsolute
        self.isEndColumnAbsolute = isEndColumnAbsolute
        self.isEndRowAbsolute = isEndRowAbsolute
        self.isRowAbsolute = isRowAbsolute
        self.placeholder = placeholder
        self.presetIdentifier = presetIdentifier
        self.startColumnIdentifier = startColumnIdentifier
        self.startRowIdentifier = startRowIdentifier
        self.tableIdentifier = tableIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormulaCellReferenceSchema convenience initializers and mutators

public extension TableCellFormulaCellReferenceSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormulaCellReferenceSchema.self, from: data)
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
        displayNotation: String?? = nil,
        endColumnIdentifier: String?? = nil,
        endRowIdentifier: String?? = nil,
        isColumnAbsolute: Bool?? = nil,
        isEndColumnAbsolute: Bool?? = nil,
        isEndRowAbsolute: Bool?? = nil,
        isRowAbsolute: Bool?? = nil,
        placeholder: String? = nil,
        presetIdentifier: String?? = nil,
        startColumnIdentifier: String? = nil,
        startRowIdentifier: String? = nil,
        tableIdentifier: String?? = nil,
        typeIdentifier: TableCellFormulaCellReferenceSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormulaCellReferenceSchema {
        return TableCellFormulaCellReferenceSchema(
            displayNotation: displayNotation ?? self.displayNotation,
            endColumnIdentifier: endColumnIdentifier ?? self.endColumnIdentifier,
            endRowIdentifier: endRowIdentifier ?? self.endRowIdentifier,
            isColumnAbsolute: isColumnAbsolute ?? self.isColumnAbsolute,
            isEndColumnAbsolute: isEndColumnAbsolute ?? self.isEndColumnAbsolute,
            isEndRowAbsolute: isEndRowAbsolute ?? self.isEndRowAbsolute,
            isRowAbsolute: isRowAbsolute ?? self.isRowAbsolute,
            placeholder: placeholder ?? self.placeholder,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            startColumnIdentifier: startColumnIdentifier ?? self.startColumnIdentifier,
            startRowIdentifier: startRowIdentifier ?? self.startRowIdentifier,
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
