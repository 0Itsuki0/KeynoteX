import Foundation

/// The styles that make up one table style preset.
///
/// Each style applies to one region of a table, and the category and label styles are
/// numbered by grouping depth, with `1` the outermost. The category and pivot styles apply
/// to categorized and pivot tables, which version 1.0 doesn't support. An omitted style is
/// filled in from the collection's other styles.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.TableStyleCollection
/// for full documentation.
// MARK: - StylesheetTableStyleCollectionSchema
public struct StylesheetTableStyleCollectionSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var bodyCellStyle: StylesheetTableStyleCollectionCellStyleSchema
    @Indirect public var bodyStrokeStyle: StylesheetTableStyleCollectionBodyStrokeStyleSchema
    @Indirect public var bodyTextStyle: StylesheetParagraphStyleSchema
    /// The cell styling for the group rows of a categorized table at grouping depth 1.
    @Indirect public var categoryLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the group rows of a categorized table at grouping depth 1.
    @Indirect public var categoryLevel1TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the group rows of a categorized table at grouping depth 2.
    @Indirect public var categoryLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the group rows of a categorized table at grouping depth 2.
    @Indirect public var categoryLevel2TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the group rows of a categorized table at grouping depth 3.
    @Indirect public var categoryLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the group rows of a categorized table at grouping depth 3.
    @Indirect public var categoryLevel3TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the group rows of a categorized table at grouping depth 4.
    @Indirect public var categoryLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the group rows of a categorized table at grouping depth 4.
    @Indirect public var categoryLevel4TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the group rows of a categorized table at grouping depth 5.
    @Indirect public var categoryLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the group rows of a categorized table at grouping depth 5.
    @Indirect public var categoryLevel5TextStyle: StylesheetParagraphStyleSchema?
    @Indirect public var footerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema
    @Indirect public var footerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema
    @Indirect public var footerRowTextStyle: StylesheetParagraphStyleSchema
    @Indirect public var headerColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema
    @Indirect public var headerColumnStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema
    @Indirect public var headerColumnTextStyle: StylesheetParagraphStyleSchema
    @Indirect public var headerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema
    @Indirect public var headerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema
    @Indirect public var headerRowTextStyle: StylesheetParagraphStyleSchema
    /// The cell styling for the row of captions naming a group's summary values, at grouping
    /// depth 1.
    @Indirect public var labelLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the row of captions naming a group's summary values, at grouping
    /// depth 1.
    @Indirect public var labelLevel1TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the row of captions naming a group's summary values, at grouping
    /// depth 2.
    @Indirect public var labelLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the row of captions naming a group's summary values, at grouping
    /// depth 2.
    @Indirect public var labelLevel2TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the row of captions naming a group's summary values, at grouping
    /// depth 3.
    @Indirect public var labelLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the row of captions naming a group's summary values, at grouping
    /// depth 3.
    @Indirect public var labelLevel3TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the row of captions naming a group's summary values, at grouping
    /// depth 4.
    @Indirect public var labelLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the row of captions naming a group's summary values, at grouping
    /// depth 4.
    @Indirect public var labelLevel4TextStyle: StylesheetParagraphStyleSchema?
    /// The cell styling for the row of captions naming a group's summary values, at grouping
    /// depth 5.
    @Indirect public var labelLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The text style used in the row of captions naming a group's summary values, at grouping
    /// depth 5.
    @Indirect public var labelLevel5TextStyle: StylesheetParagraphStyleSchema?
    @Indirect public var overallStyle: StylesheetTableStyleCollectionOverallStyleSchema
    /// The cell styling for the subtotal columns in the body of a pivot table.
    @Indirect public var pivotBodySummaryColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The cell styling for the subtotal rows in the body of a pivot table.
    @Indirect public var pivotBodySummaryRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The cell styling for the header column cells that label a pivot table's subtotal rows.
    @Indirect public var pivotHeaderColumnSummaryCellStyle: StylesheetTableStyleCollectionCellStyleSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var tableNameShapeStyle: StylesheetShapeStyleSchema?
    @Indirect public var tableNameStyle: StylesheetParagraphStyleSchema?
    public var typeIdentifier: StylesheetTableStyleCollectionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bodyCellStyle = "body_cell_style"
        case bodyStrokeStyle = "body_stroke_style"
        case bodyTextStyle = "body_text_style"
        case categoryLevel1CellStyle = "category_level1_cell_style"
        case categoryLevel1TextStyle = "category_level1_text_style"
        case categoryLevel2CellStyle = "category_level2_cell_style"
        case categoryLevel2TextStyle = "category_level2_text_style"
        case categoryLevel3CellStyle = "category_level3_cell_style"
        case categoryLevel3TextStyle = "category_level3_text_style"
        case categoryLevel4CellStyle = "category_level4_cell_style"
        case categoryLevel4TextStyle = "category_level4_text_style"
        case categoryLevel5CellStyle = "category_level5_cell_style"
        case categoryLevel5TextStyle = "category_level5_text_style"
        case footerRowCellStyle = "footer_row_cell_style"
        case footerRowStrokeStyle = "footer_row_stroke_style"
        case footerRowTextStyle = "footer_row_text_style"
        case headerColumnCellStyle = "header_column_cell_style"
        case headerColumnStrokeStyle = "header_column_stroke_style"
        case headerColumnTextStyle = "header_column_text_style"
        case headerRowCellStyle = "header_row_cell_style"
        case headerRowStrokeStyle = "header_row_stroke_style"
        case headerRowTextStyle = "header_row_text_style"
        case labelLevel1CellStyle = "label_level1_cell_style"
        case labelLevel1TextStyle = "label_level1_text_style"
        case labelLevel2CellStyle = "label_level2_cell_style"
        case labelLevel2TextStyle = "label_level2_text_style"
        case labelLevel3CellStyle = "label_level3_cell_style"
        case labelLevel3TextStyle = "label_level3_text_style"
        case labelLevel4CellStyle = "label_level4_cell_style"
        case labelLevel4TextStyle = "label_level4_text_style"
        case labelLevel5CellStyle = "label_level5_cell_style"
        case labelLevel5TextStyle = "label_level5_text_style"
        case overallStyle = "overall_style"
        case pivotBodySummaryColumnCellStyle = "pivot_body_summary_column_cell_style"
        case pivotBodySummaryRowCellStyle = "pivot_body_summary_row_cell_style"
        case pivotHeaderColumnSummaryCellStyle = "pivot_header_column_summary_cell_style"
        case presetIdentifier = "preset_identifier"
        case tableNameShapeStyle = "table_name_shape_style"
        case tableNameStyle = "table_name_style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bodyCellStyle: StylesheetTableStyleCollectionCellStyleSchema, bodyStrokeStyle: StylesheetTableStyleCollectionBodyStrokeStyleSchema, bodyTextStyle: StylesheetParagraphStyleSchema, categoryLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, categoryLevel1TextStyle: StylesheetParagraphStyleSchema?, categoryLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, categoryLevel2TextStyle: StylesheetParagraphStyleSchema?, categoryLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, categoryLevel3TextStyle: StylesheetParagraphStyleSchema?, categoryLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, categoryLevel4TextStyle: StylesheetParagraphStyleSchema?, categoryLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, categoryLevel5TextStyle: StylesheetParagraphStyleSchema?, footerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema, footerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema, footerRowTextStyle: StylesheetParagraphStyleSchema, headerColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema, headerColumnStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema, headerColumnTextStyle: StylesheetParagraphStyleSchema, headerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema, headerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema, headerRowTextStyle: StylesheetParagraphStyleSchema, labelLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, labelLevel1TextStyle: StylesheetParagraphStyleSchema?, labelLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, labelLevel2TextStyle: StylesheetParagraphStyleSchema?, labelLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, labelLevel3TextStyle: StylesheetParagraphStyleSchema?, labelLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, labelLevel4TextStyle: StylesheetParagraphStyleSchema?, labelLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?, labelLevel5TextStyle: StylesheetParagraphStyleSchema?, overallStyle: StylesheetTableStyleCollectionOverallStyleSchema, pivotBodySummaryColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema?, pivotBodySummaryRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema?, pivotHeaderColumnSummaryCellStyle: StylesheetTableStyleCollectionCellStyleSchema?, presetIdentifier: String?, tableNameShapeStyle: StylesheetShapeStyleSchema?, tableNameStyle: StylesheetParagraphStyleSchema?, typeIdentifier: StylesheetTableStyleCollectionSchemaTypeIdentifier?, version: String?) {
        self.bodyCellStyle = bodyCellStyle
        self.bodyStrokeStyle = bodyStrokeStyle
        self.bodyTextStyle = bodyTextStyle
        self.categoryLevel1CellStyle = categoryLevel1CellStyle
        self.categoryLevel1TextStyle = categoryLevel1TextStyle
        self.categoryLevel2CellStyle = categoryLevel2CellStyle
        self.categoryLevel2TextStyle = categoryLevel2TextStyle
        self.categoryLevel3CellStyle = categoryLevel3CellStyle
        self.categoryLevel3TextStyle = categoryLevel3TextStyle
        self.categoryLevel4CellStyle = categoryLevel4CellStyle
        self.categoryLevel4TextStyle = categoryLevel4TextStyle
        self.categoryLevel5CellStyle = categoryLevel5CellStyle
        self.categoryLevel5TextStyle = categoryLevel5TextStyle
        self.footerRowCellStyle = footerRowCellStyle
        self.footerRowStrokeStyle = footerRowStrokeStyle
        self.footerRowTextStyle = footerRowTextStyle
        self.headerColumnCellStyle = headerColumnCellStyle
        self.headerColumnStrokeStyle = headerColumnStrokeStyle
        self.headerColumnTextStyle = headerColumnTextStyle
        self.headerRowCellStyle = headerRowCellStyle
        self.headerRowStrokeStyle = headerRowStrokeStyle
        self.headerRowTextStyle = headerRowTextStyle
        self.labelLevel1CellStyle = labelLevel1CellStyle
        self.labelLevel1TextStyle = labelLevel1TextStyle
        self.labelLevel2CellStyle = labelLevel2CellStyle
        self.labelLevel2TextStyle = labelLevel2TextStyle
        self.labelLevel3CellStyle = labelLevel3CellStyle
        self.labelLevel3TextStyle = labelLevel3TextStyle
        self.labelLevel4CellStyle = labelLevel4CellStyle
        self.labelLevel4TextStyle = labelLevel4TextStyle
        self.labelLevel5CellStyle = labelLevel5CellStyle
        self.labelLevel5TextStyle = labelLevel5TextStyle
        self.overallStyle = overallStyle
        self.pivotBodySummaryColumnCellStyle = pivotBodySummaryColumnCellStyle
        self.pivotBodySummaryRowCellStyle = pivotBodySummaryRowCellStyle
        self.pivotHeaderColumnSummaryCellStyle = pivotHeaderColumnSummaryCellStyle
        self.presetIdentifier = presetIdentifier
        self.tableNameShapeStyle = tableNameShapeStyle
        self.tableNameStyle = tableNameStyle
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetTableStyleCollectionSchema convenience initializers and mutators

public extension StylesheetTableStyleCollectionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetTableStyleCollectionSchema.self, from: data)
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
        bodyCellStyle: StylesheetTableStyleCollectionCellStyleSchema? = nil,
        bodyStrokeStyle: StylesheetTableStyleCollectionBodyStrokeStyleSchema? = nil,
        bodyTextStyle: StylesheetParagraphStyleSchema? = nil,
        categoryLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        categoryLevel1TextStyle: StylesheetParagraphStyleSchema?? = nil,
        categoryLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        categoryLevel2TextStyle: StylesheetParagraphStyleSchema?? = nil,
        categoryLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        categoryLevel3TextStyle: StylesheetParagraphStyleSchema?? = nil,
        categoryLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        categoryLevel4TextStyle: StylesheetParagraphStyleSchema?? = nil,
        categoryLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        categoryLevel5TextStyle: StylesheetParagraphStyleSchema?? = nil,
        footerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema? = nil,
        footerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema? = nil,
        footerRowTextStyle: StylesheetParagraphStyleSchema? = nil,
        headerColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema? = nil,
        headerColumnStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema? = nil,
        headerColumnTextStyle: StylesheetParagraphStyleSchema? = nil,
        headerRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema? = nil,
        headerRowStrokeStyle: StylesheetTableStyleCollectionHeaderFooterStrokeStyleSchema? = nil,
        headerRowTextStyle: StylesheetParagraphStyleSchema? = nil,
        labelLevel1CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        labelLevel1TextStyle: StylesheetParagraphStyleSchema?? = nil,
        labelLevel2CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        labelLevel2TextStyle: StylesheetParagraphStyleSchema?? = nil,
        labelLevel3CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        labelLevel3TextStyle: StylesheetParagraphStyleSchema?? = nil,
        labelLevel4CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        labelLevel4TextStyle: StylesheetParagraphStyleSchema?? = nil,
        labelLevel5CellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        labelLevel5TextStyle: StylesheetParagraphStyleSchema?? = nil,
        overallStyle: StylesheetTableStyleCollectionOverallStyleSchema? = nil,
        pivotBodySummaryColumnCellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        pivotBodySummaryRowCellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        pivotHeaderColumnSummaryCellStyle: StylesheetTableStyleCollectionCellStyleSchema?? = nil,
        presetIdentifier: String?? = nil,
        tableNameShapeStyle: StylesheetShapeStyleSchema?? = nil,
        tableNameStyle: StylesheetParagraphStyleSchema?? = nil,
        typeIdentifier: StylesheetTableStyleCollectionSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetTableStyleCollectionSchema {
        return StylesheetTableStyleCollectionSchema(
            bodyCellStyle: bodyCellStyle ?? self.bodyCellStyle,
            bodyStrokeStyle: bodyStrokeStyle ?? self.bodyStrokeStyle,
            bodyTextStyle: bodyTextStyle ?? self.bodyTextStyle,
            categoryLevel1CellStyle: categoryLevel1CellStyle ?? self.categoryLevel1CellStyle,
            categoryLevel1TextStyle: categoryLevel1TextStyle ?? self.categoryLevel1TextStyle,
            categoryLevel2CellStyle: categoryLevel2CellStyle ?? self.categoryLevel2CellStyle,
            categoryLevel2TextStyle: categoryLevel2TextStyle ?? self.categoryLevel2TextStyle,
            categoryLevel3CellStyle: categoryLevel3CellStyle ?? self.categoryLevel3CellStyle,
            categoryLevel3TextStyle: categoryLevel3TextStyle ?? self.categoryLevel3TextStyle,
            categoryLevel4CellStyle: categoryLevel4CellStyle ?? self.categoryLevel4CellStyle,
            categoryLevel4TextStyle: categoryLevel4TextStyle ?? self.categoryLevel4TextStyle,
            categoryLevel5CellStyle: categoryLevel5CellStyle ?? self.categoryLevel5CellStyle,
            categoryLevel5TextStyle: categoryLevel5TextStyle ?? self.categoryLevel5TextStyle,
            footerRowCellStyle: footerRowCellStyle ?? self.footerRowCellStyle,
            footerRowStrokeStyle: footerRowStrokeStyle ?? self.footerRowStrokeStyle,
            footerRowTextStyle: footerRowTextStyle ?? self.footerRowTextStyle,
            headerColumnCellStyle: headerColumnCellStyle ?? self.headerColumnCellStyle,
            headerColumnStrokeStyle: headerColumnStrokeStyle ?? self.headerColumnStrokeStyle,
            headerColumnTextStyle: headerColumnTextStyle ?? self.headerColumnTextStyle,
            headerRowCellStyle: headerRowCellStyle ?? self.headerRowCellStyle,
            headerRowStrokeStyle: headerRowStrokeStyle ?? self.headerRowStrokeStyle,
            headerRowTextStyle: headerRowTextStyle ?? self.headerRowTextStyle,
            labelLevel1CellStyle: labelLevel1CellStyle ?? self.labelLevel1CellStyle,
            labelLevel1TextStyle: labelLevel1TextStyle ?? self.labelLevel1TextStyle,
            labelLevel2CellStyle: labelLevel2CellStyle ?? self.labelLevel2CellStyle,
            labelLevel2TextStyle: labelLevel2TextStyle ?? self.labelLevel2TextStyle,
            labelLevel3CellStyle: labelLevel3CellStyle ?? self.labelLevel3CellStyle,
            labelLevel3TextStyle: labelLevel3TextStyle ?? self.labelLevel3TextStyle,
            labelLevel4CellStyle: labelLevel4CellStyle ?? self.labelLevel4CellStyle,
            labelLevel4TextStyle: labelLevel4TextStyle ?? self.labelLevel4TextStyle,
            labelLevel5CellStyle: labelLevel5CellStyle ?? self.labelLevel5CellStyle,
            labelLevel5TextStyle: labelLevel5TextStyle ?? self.labelLevel5TextStyle,
            overallStyle: overallStyle ?? self.overallStyle,
            pivotBodySummaryColumnCellStyle: pivotBodySummaryColumnCellStyle ?? self.pivotBodySummaryColumnCellStyle,
            pivotBodySummaryRowCellStyle: pivotBodySummaryRowCellStyle ?? self.pivotBodySummaryRowCellStyle,
            pivotHeaderColumnSummaryCellStyle: pivotHeaderColumnSummaryCellStyle ?? self.pivotHeaderColumnSummaryCellStyle,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            tableNameShapeStyle: tableNameShapeStyle ?? self.tableNameShapeStyle,
            tableNameStyle: tableNameStyle ?? self.tableNameStyle,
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
