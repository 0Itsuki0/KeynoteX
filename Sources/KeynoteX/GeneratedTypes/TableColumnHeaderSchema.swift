import Foundation

/// The metadata for a column in a table.
///
/// Its default formatting and styling apply to the body cells in the column.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ColumnHeader for
/// full documentation.
// MARK: - TableColumnHeaderSchema
public struct TableColumnHeaderSchema: Codable, Hashable, Equatable, Sendable {
    /// The default data format (such as number, currency, or date) for body cells in the column.
    /// Header and footer rows aren't affected. `Table.Cell.cell_format` overrides it for an
    /// individual cell.
    @Indirect public var cellFormat: TableCellFormatSchema?
    /// The default cell styling (fill, alignment, padding, and wrap) for body cells in the
    /// column. `Table.Cell.cell_properties` overrides it for an individual cell.
    @Indirect public var cellProperties: TableCellPropertiesSchema?
    /// The column's stable identifier. Formula references
    /// (`Table.Cell.Formula.CellReference.start_column_identifier` and
    /// `Table.Cell.Formula.CellReference.end_column_identifier`) and merge ranges use it, so
    /// inserting or removing columns doesn't invalidate references.
    public var columnIdentifier: String?
    /// The width of the column, in points, which must be greater than 0. If it's present, it
    /// overrides `Table.default_column_width` for this column only.
    public var columnWidth: Double?
    /// The column's structural role: `body` for an ordinary data column. The other roles (group
    /// label, subtotal, and grand total) are reserved for pivot tables, which version 1.0
    /// doesn't support.
    public var kind: TableColumnHeaderKindSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The default paragraph and text style for body cells in the column.
    /// `Table.Cell.text_properties` overrides it for an individual cell.
    @Indirect public var textProperties: ParagraphPropertiesSchema?
    /// The column's display title. By default, it mirrors the value of the column's first header
    /// cell; for a column with no header or a blank header, a generic name (for example, `Column
    /// C`) may be used.
    public var title: String?
    public var typeIdentifier: TableColumnHeaderSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// Whether this column is visible. Hidden columns are still counted by `number_of_columns`.
    public var visibilityState: TableColumnHeaderVisibilityStateSchema?

    public enum CodingKeys: String, CodingKey {
        case cellFormat = "cell_format"
        case cellProperties = "cell_properties"
        case columnIdentifier = "column_identifier"
        case columnWidth = "column_width"
        case kind = "kind"
        case presetIdentifier = "preset_identifier"
        case textProperties = "text_properties"
        case title = "title"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case visibilityState = "visibility_state"
    }

    public init(cellFormat: TableCellFormatSchema?, cellProperties: TableCellPropertiesSchema?, columnIdentifier: String?, columnWidth: Double?, kind: TableColumnHeaderKindSchema?, presetIdentifier: String?, textProperties: ParagraphPropertiesSchema?, title: String?, typeIdentifier: TableColumnHeaderSchemaTypeIdentifier?, version: String?, visibilityState: TableColumnHeaderVisibilityStateSchema?) {
        self.cellFormat = cellFormat
        self.cellProperties = cellProperties
        self.columnIdentifier = columnIdentifier
        self.columnWidth = columnWidth
        self.kind = kind
        self.presetIdentifier = presetIdentifier
        self.textProperties = textProperties
        self.title = title
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.visibilityState = visibilityState
    }
}

// MARK: TableColumnHeaderSchema convenience initializers and mutators

public extension TableColumnHeaderSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableColumnHeaderSchema.self, from: data)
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
        cellFormat: TableCellFormatSchema?? = nil,
        cellProperties: TableCellPropertiesSchema?? = nil,
        columnIdentifier: String?? = nil,
        columnWidth: Double?? = nil,
        kind: TableColumnHeaderKindSchema?? = nil,
        presetIdentifier: String?? = nil,
        textProperties: ParagraphPropertiesSchema?? = nil,
        title: String?? = nil,
        typeIdentifier: TableColumnHeaderSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        visibilityState: TableColumnHeaderVisibilityStateSchema?? = nil
    ) -> TableColumnHeaderSchema {
        return TableColumnHeaderSchema(
            cellFormat: cellFormat ?? self.cellFormat,
            cellProperties: cellProperties ?? self.cellProperties,
            columnIdentifier: columnIdentifier ?? self.columnIdentifier,
            columnWidth: columnWidth ?? self.columnWidth,
            kind: kind ?? self.kind,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            textProperties: textProperties ?? self.textProperties,
            title: title ?? self.title,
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
