import Foundation

/// A table of cells, nested two levels deep.
///
/// `content` holds the table's rows, ordered top to bottom, and each row's `cells` holds
/// that row's cells, ordered left to right. The first `number_of_header_rows` rows are
/// header rows, and the last `number_of_footer_rows` are footer rows. Rows and cells that
/// carry nothing may be omitted, so `Table.Row.row_index` and `Table.Cell.column_index` mark
/// where a run resumes after a gap. On a slide, a table whose `title` is absent, has no
/// text, or reads `Unnamed` or `Unnamed Table` gets a default name such as Table `1` as its
/// built-in title, and Keynote renames tables there that share a name the same way until
/// each has its own; which of them keeps the name isn't defined, and Keynote reports no
/// warning.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and `TitleOwning`,
/// as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table for full
/// documentation.
///
/// The source data this table was derived from. It's reserved for categorized and pivot
/// tables, which version 1.0 doesn't support. Its rows and columns carry their own
/// identifiers, independent of the ones this table's `content`, `column_headers`, and
/// `merges` use.
// MARK: - TableSchema
public struct TableSchema: Codable, Hashable, Equatable, Sendable {
    /// A Boolean value that indicates whether the object's width-to-height ratio is locked when
    /// the object resizes. The lock doesn't constrain the `geometry` property. If this property
    /// is absent, images, movies, and groups default to `true`, and other objects to `false`.
    public var aspectRatioLocked: Bool?
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The metadata for each column, including its stable column ID, its display title, its
    /// default cell format, style, and text, and an optional column width override. It provides
    /// the column identity that formula references and merges use. There's one entry for each
    /// column, in left-to-right order, so an entry's position here is that column's position in
    /// every row's `cells`.
    public var columnHeaders: [TableColumnHeaderSchema]?
    /// The shared sets of conditional highlighting rules. Cells reference a set by ID in
    /// `Table.Cell.conditional_style_set_identifier`, so the same rules can be reused across
    /// many cells without duplication.
    public var conditionalStyleSets: [TableConditionalStyleSetSchema]?
    /// The table's rows as displayed, including header and footer rows; trailing blank rows can
    /// be omitted. Hidden and filtered rows are included, marked by their
    /// `Table.Row.visibility_state`.
    public var content: [TableRowSchema]?
    /// The shared custom-format definitions. Cells whose `cell_format.format_type` is `custom`
    /// reference one of these by ID in `cell_format.custom_format_identifier`, so the same
    /// format definition can be reused across many cells without duplication.
    public var customFormats: [TableCustomFormatSchema]?
    /// The default column width, in points, which must be greater than 0. It's used for any
    /// column that doesn't override it with `Table.ColumnHeader.column_width`.
    public var defaultColumnWidth: Double?
    /// The default row height, in points, which must be greater than 0. It's used for any row
    /// that doesn't override it with `Table.Row.row_height`.
    public var defaultRowHeight: Double?
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// The cell ranges that are each visually merged into a single cell. The content is in the
    /// top-left cell, and the other cells in the range are blank. Each range names its corners
    /// by this table's row and column IDs. If a corner names a row or column the table doesn't
    /// have, or a range's end comes before its start, Keynote drops the whole table, with a
    /// warning, instead of loading the table without that merge.
    public var merges: [TableCellRangeSchema]?
    /// The total number of columns in the table, including header, body, and hidden columns. A
    /// count below 1, or above the largest supported column count, is adjusted to the nearest
    /// supported count rather than rejected.
    public var numberOfColumns: Int
    /// The number of footer rows at the bottom of the table, which are styled separately from
    /// body rows and typically contain totals or summaries. A negative count is treated as zero,
    /// and if `number_of_header_rows` plus `number_of_footer_rows` would exceed
    /// `number_of_rows`, the footer count is reduced to fit rather than rejected.
    public var numberOfFooterRows: Int?
    /// The number of header columns at the leading edge of the table, which are styled
    /// separately from body columns and typically contain row labels. A negative count, or one
    /// greater than `number_of_columns`, is adjusted to fit rather than rejected.
    public var numberOfHeaderColumns: Int?
    /// The number of header rows at the top of the table, which are styled separately from body
    /// rows and typically contain column titles. A negative count, or one greater than
    /// `number_of_rows`, is adjusted to fit rather than rejected.
    public var numberOfHeaderRows: Int?
    /// The total number of rows in the table, including header, body, footer, hidden, and
    /// filtered rows. A count below 1, or above the largest supported row count, is adjusted to
    /// the nearest supported count rather than rejected.
    public var numberOfRows: Int
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether a border is drawn around the table's name (title) box. The border uses the header
    /// row's border stroke, `Table.VisualProperties.header_row_stroke_properties.border_stroke`.
    public var tableNameBorderEnabled: Bool?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// The filter and sort rules applied to this table, in `filter_set` and `sort`; `content`
    /// holds the result.
    @Indirect public var transformation: TableTransformationInfoSchema?
    public let typeIdentifier: TableSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The default styles for the whole table. These are table-level properties, such as strokes
    /// and alternating row fills, plus default cell and text properties for each region (body,
    /// header rows, header columns, and footer rows). Cell- and column-level overrides take
    /// precedence over these defaults.
    @Indirect public var visualProperties: TableVisualPropertiesSchema?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case columnHeaders = "column_headers"
        case conditionalStyleSets = "conditional_style_sets"
        case content = "content"
        case customFormats = "custom_formats"
        case defaultColumnWidth = "default_column_width"
        case defaultRowHeight = "default_row_height"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case merges = "merges"
        case numberOfColumns = "number_of_columns"
        case numberOfFooterRows = "number_of_footer_rows"
        case numberOfHeaderColumns = "number_of_header_columns"
        case numberOfHeaderRows = "number_of_header_rows"
        case numberOfRows = "number_of_rows"
        case presetIdentifier = "preset_identifier"
        case tableNameBorderEnabled = "table_name_border_enabled"
        case title = "title"
        case transformation = "transformation"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case visualProperties = "visual_properties"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, columnHeaders: [TableColumnHeaderSchema]?, conditionalStyleSets: [TableConditionalStyleSetSchema]?, content: [TableRowSchema]?, customFormats: [TableCustomFormatSchema]?, defaultColumnWidth: Double?, defaultRowHeight: Double?, description: String?, geometry: GeometrySchema?, identifier: String?, merges: [TableCellRangeSchema]?, numberOfColumns: Int, numberOfFooterRows: Int?, numberOfHeaderColumns: Int?, numberOfHeaderRows: Int?, numberOfRows: Int, presetIdentifier: String?, tableNameBorderEnabled: Bool?, title: LabelSchema?, transformation: TableTransformationInfoSchema?, typeIdentifier: TableSchemaTypeIdentifier?, version: String?, visualProperties: TableVisualPropertiesSchema?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.columnHeaders = columnHeaders
        self.conditionalStyleSets = conditionalStyleSets
        self.content = content
        self.customFormats = customFormats
        self.defaultColumnWidth = defaultColumnWidth
        self.defaultRowHeight = defaultRowHeight
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.merges = merges
        self.numberOfColumns = numberOfColumns
        self.numberOfFooterRows = numberOfFooterRows
        self.numberOfHeaderColumns = numberOfHeaderColumns
        self.numberOfHeaderRows = numberOfHeaderRows
        self.numberOfRows = numberOfRows
        self.presetIdentifier = presetIdentifier
        self.tableNameBorderEnabled = tableNameBorderEnabled
        self.title = title
        self.transformation = transformation
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.visualProperties = visualProperties
    }
}

// MARK: TableSchema convenience initializers and mutators

public extension TableSchema {
    init(data: Data) throws {
        let me = try newJSONDecoder().decode(TableSchema.self, from: data)
        self.init(aspectRatioLocked: me.aspectRatioLocked, caption: me.caption, columnHeaders: me.columnHeaders, conditionalStyleSets: me.conditionalStyleSets, content: me.content, customFormats: me.customFormats, defaultColumnWidth: me.defaultColumnWidth, defaultRowHeight: me.defaultRowHeight, description: me.description, geometry: me.geometry, identifier: me.identifier, merges: me.merges, numberOfColumns: me.numberOfColumns, numberOfFooterRows: me.numberOfFooterRows, numberOfHeaderColumns: me.numberOfHeaderColumns, numberOfHeaderRows: me.numberOfHeaderRows, numberOfRows: me.numberOfRows, presetIdentifier: me.presetIdentifier, tableNameBorderEnabled: me.tableNameBorderEnabled, title: me.title, transformation: me.transformation, typeIdentifier: me.typeIdentifier, version: me.version, visualProperties: me.visualProperties)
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
        aspectRatioLocked: Bool?? = nil,
        caption: LabelSchema?? = nil,
        columnHeaders: [TableColumnHeaderSchema]?? = nil,
        conditionalStyleSets: [TableConditionalStyleSetSchema]?? = nil,
        content: [TableRowSchema]?? = nil,
        customFormats: [TableCustomFormatSchema]?? = nil,
        defaultColumnWidth: Double?? = nil,
        defaultRowHeight: Double?? = nil,
        description: String?? = nil,
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        merges: [TableCellRangeSchema]?? = nil,
        numberOfColumns: Int? = nil,
        numberOfFooterRows: Int?? = nil,
        numberOfHeaderColumns: Int?? = nil,
        numberOfHeaderRows: Int?? = nil,
        numberOfRows: Int? = nil,
        presetIdentifier: String?? = nil,
        tableNameBorderEnabled: Bool?? = nil,
        title: LabelSchema?? = nil,
        transformation: TableTransformationInfoSchema?? = nil,
        typeIdentifier: TableSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        visualProperties: TableVisualPropertiesSchema?? = nil
    ) -> TableSchema {
        return TableSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            columnHeaders: columnHeaders ?? self.columnHeaders,
            conditionalStyleSets: conditionalStyleSets ?? self.conditionalStyleSets,
            content: content ?? self.content,
            customFormats: customFormats ?? self.customFormats,
            defaultColumnWidth: defaultColumnWidth ?? self.defaultColumnWidth,
            defaultRowHeight: defaultRowHeight ?? self.defaultRowHeight,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            merges: merges ?? self.merges,
            numberOfColumns: numberOfColumns ?? self.numberOfColumns,
            numberOfFooterRows: numberOfFooterRows ?? self.numberOfFooterRows,
            numberOfHeaderColumns: numberOfHeaderColumns ?? self.numberOfHeaderColumns,
            numberOfHeaderRows: numberOfHeaderRows ?? self.numberOfHeaderRows,
            numberOfRows: numberOfRows ?? self.numberOfRows,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            tableNameBorderEnabled: tableNameBorderEnabled ?? self.tableNameBorderEnabled,
            title: title ?? self.title,
            transformation: transformation ?? self.transformation,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            visualProperties: visualProperties ?? self.visualProperties
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
