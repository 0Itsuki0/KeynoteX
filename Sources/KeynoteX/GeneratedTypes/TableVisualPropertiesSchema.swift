import Foundation

/// The default styles for the whole table. These are table-level properties, such as strokes
/// and alternating row fills, plus default cell and text properties for each region (body,
/// header rows, header columns, and footer rows). Cell- and column-level overrides take
/// precedence over these defaults.
///
/// The default styling of a table, broken down by region.
///
/// It holds one set of table-wide settings, `overall_properties`, plus paired cell, text,
/// and stroke settings for the body and for each header and footer region. A header or
/// footer region's settings override the body defaults; per-row, per-column, and per-cell
/// overrides take precedence over everything here.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.VisualProperties
/// for full documentation.
// MARK: - TableVisualPropertiesSchema
public struct TableVisualPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    /// The default cell styling (fill, alignment, padding, and wrap) applied to body cells: the
    /// cells outside the header rows, header columns, and footer rows.
    @Indirect public var bodyCellProperties: TableCellPropertiesSchema?
    /// The outer borders and interior gridlines of the body region, and their visibility toggles.
    @Indirect public var bodyStrokeProperties: TableVisualPropertiesBodyStrokePropertiesSchema?
    /// The default paragraph and text style (font, size, color, and alignment) applied to body
    /// cells.
    @Indirect public var bodyTextProperties: ParagraphPropertiesSchema?
    /// The default cell styling for footer rows. It overrides `body_cell_properties` for the
    /// cells in the bottom `Table.number_of_footer_rows` rows.
    @Indirect public var footerRowCellProperties: TableCellPropertiesSchema?
    /// The outer border, body separator, and interior gridlines of the footer-rows region, plus
    /// visibility toggles.
    @Indirect public var footerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?
    /// The default text style for footer rows. It overrides `body_text_properties` for the cells
    /// in the bottom `Table.number_of_footer_rows` rows.
    @Indirect public var footerRowTextProperties: ParagraphPropertiesSchema?
    /// The default cell styling for header columns. It overrides `body_cell_properties` for the
    /// cells in the leading `Table.number_of_header_columns` columns.
    @Indirect public var headerColumnCellProperties: TableCellPropertiesSchema?
    /// The outer border, body separator, and interior gridlines of the header-columns region,
    /// plus visibility toggles.
    @Indirect public var headerColumnStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?
    /// The default text style for header columns. It overrides `body_text_properties` for the
    /// cells in the leading `Table.number_of_header_columns` columns.
    @Indirect public var headerColumnTextProperties: ParagraphPropertiesSchema?
    /// The default cell styling for header rows. It overrides `body_cell_properties` for the
    /// cells in the top `Table.number_of_header_rows` rows.
    @Indirect public var headerRowCellProperties: TableCellPropertiesSchema?
    /// The outer border, body separator, and interior gridlines of the header-rows region, plus
    /// visibility toggles.
    @Indirect public var headerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?
    /// The default text style for header rows. It overrides `body_text_properties` for the cells
    /// in the top `Table.number_of_header_rows` rows.
    @Indirect public var headerRowTextProperties: ParagraphPropertiesSchema?
    /// The table-wide style settings, which include alternating-row fill, writing direction,
    /// auto-resize, rounded corners, and other settings for the whole table. Strokes are set in
    /// each region's stroke properties (`body_stroke_properties` and its header-row,
    /// header-column, and footer-row counterparts), and cell settings in the matching cell
    /// properties.
    @Indirect public var overallProperties: TableVisualPropertiesOverallPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableVisualPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bodyCellProperties = "body_cell_properties"
        case bodyStrokeProperties = "body_stroke_properties"
        case bodyTextProperties = "body_text_properties"
        case footerRowCellProperties = "footer_row_cell_properties"
        case footerRowStrokeProperties = "footer_row_stroke_properties"
        case footerRowTextProperties = "footer_row_text_properties"
        case headerColumnCellProperties = "header_column_cell_properties"
        case headerColumnStrokeProperties = "header_column_stroke_properties"
        case headerColumnTextProperties = "header_column_text_properties"
        case headerRowCellProperties = "header_row_cell_properties"
        case headerRowStrokeProperties = "header_row_stroke_properties"
        case headerRowTextProperties = "header_row_text_properties"
        case overallProperties = "overall_properties"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bodyCellProperties: TableCellPropertiesSchema?, bodyStrokeProperties: TableVisualPropertiesBodyStrokePropertiesSchema?, bodyTextProperties: ParagraphPropertiesSchema?, footerRowCellProperties: TableCellPropertiesSchema?, footerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?, footerRowTextProperties: ParagraphPropertiesSchema?, headerColumnCellProperties: TableCellPropertiesSchema?, headerColumnStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?, headerColumnTextProperties: ParagraphPropertiesSchema?, headerRowCellProperties: TableCellPropertiesSchema?, headerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?, headerRowTextProperties: ParagraphPropertiesSchema?, overallProperties: TableVisualPropertiesOverallPropertiesSchema?, presetIdentifier: String?, typeIdentifier: TableVisualPropertiesSchemaTypeIdentifier?, version: String?) {
        self.bodyCellProperties = bodyCellProperties
        self.bodyStrokeProperties = bodyStrokeProperties
        self.bodyTextProperties = bodyTextProperties
        self.footerRowCellProperties = footerRowCellProperties
        self.footerRowStrokeProperties = footerRowStrokeProperties
        self.footerRowTextProperties = footerRowTextProperties
        self.headerColumnCellProperties = headerColumnCellProperties
        self.headerColumnStrokeProperties = headerColumnStrokeProperties
        self.headerColumnTextProperties = headerColumnTextProperties
        self.headerRowCellProperties = headerRowCellProperties
        self.headerRowStrokeProperties = headerRowStrokeProperties
        self.headerRowTextProperties = headerRowTextProperties
        self.overallProperties = overallProperties
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableVisualPropertiesSchema convenience initializers and mutators

public extension TableVisualPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableVisualPropertiesSchema.self, from: data)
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
        bodyCellProperties: TableCellPropertiesSchema?? = nil,
        bodyStrokeProperties: TableVisualPropertiesBodyStrokePropertiesSchema?? = nil,
        bodyTextProperties: ParagraphPropertiesSchema?? = nil,
        footerRowCellProperties: TableCellPropertiesSchema?? = nil,
        footerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?? = nil,
        footerRowTextProperties: ParagraphPropertiesSchema?? = nil,
        headerColumnCellProperties: TableCellPropertiesSchema?? = nil,
        headerColumnStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?? = nil,
        headerColumnTextProperties: ParagraphPropertiesSchema?? = nil,
        headerRowCellProperties: TableCellPropertiesSchema?? = nil,
        headerRowStrokeProperties: TableVisualPropertiesHeaderFooterStrokePropertiesSchema?? = nil,
        headerRowTextProperties: ParagraphPropertiesSchema?? = nil,
        overallProperties: TableVisualPropertiesOverallPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableVisualPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableVisualPropertiesSchema {
        return TableVisualPropertiesSchema(
            bodyCellProperties: bodyCellProperties ?? self.bodyCellProperties,
            bodyStrokeProperties: bodyStrokeProperties ?? self.bodyStrokeProperties,
            bodyTextProperties: bodyTextProperties ?? self.bodyTextProperties,
            footerRowCellProperties: footerRowCellProperties ?? self.footerRowCellProperties,
            footerRowStrokeProperties: footerRowStrokeProperties ?? self.footerRowStrokeProperties,
            footerRowTextProperties: footerRowTextProperties ?? self.footerRowTextProperties,
            headerColumnCellProperties: headerColumnCellProperties ?? self.headerColumnCellProperties,
            headerColumnStrokeProperties: headerColumnStrokeProperties ?? self.headerColumnStrokeProperties,
            headerColumnTextProperties: headerColumnTextProperties ?? self.headerColumnTextProperties,
            headerRowCellProperties: headerRowCellProperties ?? self.headerRowCellProperties,
            headerRowStrokeProperties: headerRowStrokeProperties ?? self.headerRowStrokeProperties,
            headerRowTextProperties: headerRowTextProperties ?? self.headerRowTextProperties,
            overallProperties: overallProperties ?? self.overallProperties,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
