import Foundation

/// The default cell styling (fill, alignment, padding, and wrap) for body cells in the
/// column. `Table.Cell.cell_properties` overrides it for an individual cell.
///
/// The styling of a table cell, other than its strokes.
///
/// Strokes are kept separately, in `Table.Cell.Strokes`, so individual edges can be
/// overridden.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellProperties
/// for full documentation.
///
/// The cell styling to apply when the predicate is true.
///
/// The default cell styling for cells in the row. It overrides the table and column
/// defaults, and `Table.Cell.cell_properties` overrides it for an individual cell.
///
/// The cell's styling override (fill, alignment, padding, and wrap). If it's set, it
/// overrides the table-, column-, and row-level defaults for this cell only.
///
/// The default cell styling (fill, alignment, padding, and wrap) applied to body cells: the
/// cells outside the header rows, header columns, and footer rows.
///
/// The default cell styling for footer rows. It overrides `body_cell_properties` for the
/// cells in the bottom `Table.number_of_footer_rows` rows.
///
/// The default cell styling for header columns. It overrides `body_cell_properties` for the
/// cells in the leading `Table.number_of_header_columns` columns.
///
/// The default cell styling for header rows. It overrides `body_cell_properties` for the
/// cells in the top `Table.number_of_header_rows` rows.
// MARK: - TableCellPropertiesSchema
public struct TableCellPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var fill: CharacterFillClass?
    /// The inset of the cell's content from the cell's edges, in points (top, leading, bottom,
    /// and trailing).
    @Indirect public var padding: InsetsSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether text that exceeds the column width wraps to more lines (`true`) or clip (`false`).
    public var textWrap: Bool?
    public let typeIdentifier: TableCellPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The vertical alignment of content in the cell (top, middle, or bottom).
    public var verticalAlignment: VerticalAlignmentTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case fill = "fill"
        case padding = "padding"
        case presetIdentifier = "preset_identifier"
        case textWrap = "text_wrap"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case verticalAlignment = "vertical_alignment"
    }

    public init(fill: CharacterFillClass?, padding: InsetsSchema?, presetIdentifier: String?, textWrap: Bool?, typeIdentifier: TableCellPropertiesSchemaTypeIdentifier?, version: String?, verticalAlignment: VerticalAlignmentTypeSchema?) {
        self.fill = fill
        self.padding = padding
        self.presetIdentifier = presetIdentifier
        self.textWrap = textWrap
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.verticalAlignment = verticalAlignment
    }
}

// MARK: TableCellPropertiesSchema convenience initializers and mutators

public extension TableCellPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellPropertiesSchema.self, from: data)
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
        fill: CharacterFillClass?? = nil,
        padding: InsetsSchema?? = nil,
        presetIdentifier: String?? = nil,
        textWrap: Bool?? = nil,
        typeIdentifier: TableCellPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        verticalAlignment: VerticalAlignmentTypeSchema?? = nil
    ) -> TableCellPropertiesSchema {
        return TableCellPropertiesSchema(
            fill: fill ?? self.fill,
            padding: padding ?? self.padding,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            textWrap: textWrap ?? self.textWrap,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            verticalAlignment: verticalAlignment ?? self.verticalAlignment
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
