import Foundation

/// A cell in a table.
///
/// Its value is carried as a formatted display string in `value`, a typed underlying value
/// in `unformatted_value`, or both. It can also have a formula and per-cell style and format
/// overrides.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell for full
/// documentation.
// MARK: - TableCellSchema
public struct TableCellSchema: Codable, Hashable, Equatable, Sendable {
    /// The IDs of the objects, such as shapes and images, that are anchored to the cell. Keynote
    /// ignores them.
    public var anchoredObjects: [String]?
    /// The cell's value-formatting override. If it's set, it overrides the column-level default
    /// in `Table.ColumnHeader.cell_format` for this cell only.
    @Indirect public var cellFormat: TableCellFormatSchema?
    /// The cell's styling override (fill, alignment, padding, and wrap). If it's set, it
    /// overrides the table-, column-, and row-level defaults for this cell only.
    @Indirect public var cellProperties: TableCellPropertiesSchema?
    /// The zero-based column position of the cell in its row, from `0` through
    /// `Table.number_of_columns` minus 1. It's only required in a sparse row, to mark the first
    /// non-blank cell after a gap; the cells that follow are positioned sequentially.
    public var columnIndex: Int?
    /// The ID of a shared conditional style set, declared in `Table.conditional_style_sets`,
    /// that applies to the cell. The first rule in the set whose condition is true for this cell
    /// determines its conditional styling. An identifier matching no set is ignored without a
    /// warning, and the cell keeps its regular styling.
    public var conditionalStyleSetIdentifier: String?
    /// The formula that produces the cell's value. If it's present, `value` and
    /// `unformatted_value` contain the most recently computed result of evaluating the formula.
    @Indirect public var formula: TableCellFormulaSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The range that the cell's `formula` populates when it spills, with this cell at its top
    /// left. It's only meaningful for a cell whose formula spills, and it's absent when the
    /// spill is blocked. The other cells in the range hold the last spilled result and are
    /// replaced on re-evaluation. A corner ID matching no row or column of this table is ignored
    /// without a warning, and the cells it would have covered keep the values written for them.
    @Indirect public var spillRange: TableCellRangeRowColumnIDRangeSchema?
    /// The cell's stroke overrides for each edge (top, bottom, left, and right). An omitted edge
    /// falls back to the table-level stroke for the cell's region.
    @Indirect public var strokes: TableCellStrokesSchema?
    /// The cell's paragraph and text style override (font, size, color, and alignment). If it's
    /// set, it overrides the table-, column-, and row-level defaults for this cell only.
    @Indirect public var textProperties: ParagraphPropertiesSchema?
    public let typeIdentifier: TableCellSchemaTypeIdentifier?
    /// The cell's typed underlying value (`number`, `text`, `date`, `boolean`, or `rich_text`),
    /// which lets a reader recover the value's type when `value` is only the formatted string.
    /// It's absent when the value has no typed form: a formula that evaluated to an error
    /// arrives with `formula` set and an empty `value`, so an absent typed value doesn't mean
    /// the cell is empty.
    @Indirect public var unformattedValue: TableCellUnformattedValueSchema?
    /// The cell's content as a pre-formatted string (for example, `$1,234.56`, `12/25/2024`, or
    /// `42%`). It's the simplest representation, intended for readers that render the cell as
    /// plain text. For the typed value, use `unformatted_value`.
    public var value: String?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case anchoredObjects = "anchored_objects"
        case cellFormat = "cell_format"
        case cellProperties = "cell_properties"
        case columnIndex = "column_index"
        case conditionalStyleSetIdentifier = "conditional_style_set_identifier"
        case formula = "formula"
        case presetIdentifier = "preset_identifier"
        case spillRange = "spill_range"
        case strokes = "strokes"
        case textProperties = "text_properties"
        case typeIdentifier = "type_identifier"
        case unformattedValue = "unformatted_value"
        case value = "value"
        case version = "version"
    }

    public init(anchoredObjects: [String]?, cellFormat: TableCellFormatSchema?, cellProperties: TableCellPropertiesSchema?, columnIndex: Int?, conditionalStyleSetIdentifier: String?, formula: TableCellFormulaSchema?, presetIdentifier: String?, spillRange: TableCellRangeRowColumnIDRangeSchema?, strokes: TableCellStrokesSchema?, textProperties: ParagraphPropertiesSchema?, typeIdentifier: TableCellSchemaTypeIdentifier?, unformattedValue: TableCellUnformattedValueSchema?, value: String?, version: String?) {
        self.anchoredObjects = anchoredObjects
        self.cellFormat = cellFormat
        self.cellProperties = cellProperties
        self.columnIndex = columnIndex
        self.conditionalStyleSetIdentifier = conditionalStyleSetIdentifier
        self.formula = formula
        self.presetIdentifier = presetIdentifier
        self.spillRange = spillRange
        self.strokes = strokes
        self.textProperties = textProperties
        self.typeIdentifier = typeIdentifier
        self.unformattedValue = unformattedValue
        self.value = value
        self.version = version
    }
}

// MARK: TableCellSchema convenience initializers and mutators

public extension TableCellSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellSchema.self, from: data)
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
        anchoredObjects: [String]?? = nil,
        cellFormat: TableCellFormatSchema?? = nil,
        cellProperties: TableCellPropertiesSchema?? = nil,
        columnIndex: Int?? = nil,
        conditionalStyleSetIdentifier: String?? = nil,
        formula: TableCellFormulaSchema?? = nil,
        presetIdentifier: String?? = nil,
        spillRange: TableCellRangeRowColumnIDRangeSchema?? = nil,
        strokes: TableCellStrokesSchema?? = nil,
        textProperties: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: TableCellSchemaTypeIdentifier?? = nil,
        unformattedValue: TableCellUnformattedValueSchema?? = nil,
        value: String?? = nil,
        version: String?? = nil
    ) -> TableCellSchema {
        return TableCellSchema(
            anchoredObjects: anchoredObjects ?? self.anchoredObjects,
            cellFormat: cellFormat ?? self.cellFormat,
            cellProperties: cellProperties ?? self.cellProperties,
            columnIndex: columnIndex ?? self.columnIndex,
            conditionalStyleSetIdentifier: conditionalStyleSetIdentifier ?? self.conditionalStyleSetIdentifier,
            formula: formula ?? self.formula,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            spillRange: spillRange ?? self.spillRange,
            strokes: strokes ?? self.strokes,
            textProperties: textProperties ?? self.textProperties,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            unformattedValue: unformattedValue ?? self.unformattedValue,
            value: value ?? self.value,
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
