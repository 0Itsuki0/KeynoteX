import Foundation

/// A row in a table.
///
/// It holds the row's cells, optional row-level defaults (`row_height`, `cell_properties`,
/// and `text_properties`), and the stable `row_identifier` that formula references and
/// merges use.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Row for full
/// documentation.
// MARK: - TableRowSchema
public struct TableRowSchema: Codable, Hashable, Equatable, Sendable {
    /// The default cell styling for cells in the row. It overrides the table and column
    /// defaults, and `Table.Cell.cell_properties` overrides it for an individual cell.
    @Indirect public var cellProperties: TableCellPropertiesSchema?
    /// The cells in the row, ordered from left to right. The list is sparse: trailing blank
    /// cells can be omitted, and a gap in the middle is marked by `Table.Cell.column_index` on
    /// the next non-blank cell.
    public var cells: [TableCellSchema]?
    /// The row's structural role: `body` for an ordinary data row. The other roles (group label,
    /// subtotal, and grand total) are reserved for categorized and pivot tables, which version
    /// 1.0 doesn't support.
    public var kind: TableRowKindSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The height of the row, in points, which must be greater than 0. If it's present, it
    /// overrides `Table.default_row_height` for this row only.
    public var rowHeight: Double?
    /// The row's stable identifier. Formula references
    /// (`Table.Cell.Formula.CellReference.start_row_identifier` and
    /// `Table.Cell.Formula.CellReference.end_row_identifier`) and merge ranges use it, so
    /// references survive row insertions and deletions.
    public var rowIdentifier: String?
    /// The zero-based position of the row in the table, from `0` through `Table.number_of_rows`
    /// minus 1. It's required only in a sparse table, to mark the first non-blank row after a
    /// gap; the rows that follow are positioned sequentially.
    public var rowIndex: Int?
    /// The default paragraph and text style for cells in the row. It overrides the table and
    /// column defaults, and `Table.Cell.text_properties` overrides it for an individual cell.
    @Indirect public var textProperties: ParagraphPropertiesSchema?
    public let typeIdentifier: TableRowSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// Whether this row is visible, and if not, whether the user hid it or the active filter
    /// excluded it. Rows that aren't visible remain in `content`.
    public var visibilityState: TableRowVisibilityStateSchema?

    public enum CodingKeys: String, CodingKey {
        case cellProperties = "cell_properties"
        case cells = "cells"
        case kind = "kind"
        case presetIdentifier = "preset_identifier"
        case rowHeight = "row_height"
        case rowIdentifier = "row_identifier"
        case rowIndex = "row_index"
        case textProperties = "text_properties"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case visibilityState = "visibility_state"
    }

    public init(cellProperties: TableCellPropertiesSchema?, cells: [TableCellSchema]?, kind: TableRowKindSchema?, presetIdentifier: String?, rowHeight: Double?, rowIdentifier: String?, rowIndex: Int?, textProperties: ParagraphPropertiesSchema?, typeIdentifier: TableRowSchemaTypeIdentifier?, version: String?, visibilityState: TableRowVisibilityStateSchema?) {
        self.cellProperties = cellProperties
        self.cells = cells
        self.kind = kind
        self.presetIdentifier = presetIdentifier
        self.rowHeight = rowHeight
        self.rowIdentifier = rowIdentifier
        self.rowIndex = rowIndex
        self.textProperties = textProperties
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.visibilityState = visibilityState
    }
}

// MARK: TableRowSchema convenience initializers and mutators

public extension TableRowSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableRowSchema.self, from: data)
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
        cellProperties: TableCellPropertiesSchema?? = nil,
        cells: [TableCellSchema]?? = nil,
        kind: TableRowKindSchema?? = nil,
        presetIdentifier: String?? = nil,
        rowHeight: Double?? = nil,
        rowIdentifier: String?? = nil,
        rowIndex: Int?? = nil,
        textProperties: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: TableRowSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        visibilityState: TableRowVisibilityStateSchema?? = nil
    ) -> TableRowSchema {
        return TableRowSchema(
            cellProperties: cellProperties ?? self.cellProperties,
            cells: cells ?? self.cells,
            kind: kind ?? self.kind,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rowHeight: rowHeight ?? self.rowHeight,
            rowIdentifier: rowIdentifier ?? self.rowIdentifier,
            rowIndex: rowIndex ?? self.rowIndex,
            textProperties: textProperties ?? self.textProperties,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            visibilityState: visibilityState ?? self.visibilityState
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
