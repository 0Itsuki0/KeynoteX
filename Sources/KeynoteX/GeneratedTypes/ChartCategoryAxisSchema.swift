import Foundation

/// The category axis, along which Keynote lays out the chart's categories. When omitted, the
/// category axis keeps the appearance it inherits from the chart's style.
///
/// The axis along which a chart's categories are laid out, on the chart types that have
/// one.
///
/// Pie, donut, scatter, and bubble charts have no category axis. A category axis describes
/// only its own appearance; the category names themselves come from the data grid's row or
/// column labels, whichever `ChartData.plot_direction` leaves as the category direction.
///
/// This type includes the properties of `ChartAxisCommon` and `ChartLabelFormatting`, as
/// does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartCategoryAxis for
/// full documentation.
// MARK: - ChartCategoryAxisSchema
public struct ChartCategoryAxisSchema: Codable, Hashable, Equatable, Sendable {
    /// The currency code, accounting style, decimal places, negative-number style, and thousands
    /// separator of the label, used when `label_format_type` is `currency`. It takes the place
    /// of `label_number_format` for currency labels, and it's what preserves the currency code;
    /// a prefix or suffix and a custom format string aren't preserved.
    @Indirect public var labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?
    /// The date and time format of the label, used when `label_format_type` is `date_time`. An
    /// empty format string is treated as no format at all and isn't preserved.
    @Indirect public var labelDateFormat: TableCellFormatDateTimeFormatSchema?
    /// The label's duration format, used when `label_format_type` is `duration`. It covers
    /// automatic units, the smallest and largest unit, and the style.
    @Indirect public var labelDurationFormat: TableCellFormatDurationFormatSchema?
    /// The kind of formatting applied to the label's value. It also selects which of
    /// `label_number_format`, `label_currency_format`, `label_date_format`, and
    /// `label_duration_format` applies. `text`, `boolean`, and `base` have no equivalent for
    /// chart labels and behave like `number`, which is also what omitting this property means.
    public var labelFormatType: TableCellFormatFormatTypeSchema?
    /// The decimal places, negative-number style, and thousands separator of the label, used for
    /// number, percentage, and scientific labels. A value of 253 for decimal places means
    /// automatic. It's omitted for fraction, base, and custom labels, which have none of these
    /// attributes; a prefix or suffix, a fraction accuracy, and a custom format string aren't
    /// preserved. Currency labels use `label_currency_format` instead. On a stacked chart whose
    /// value axis has a `ChartValueAxis.scale` of `percent`, the value labels of each series
    /// don't use this format, and their decimal places, negative-number style, and thousands
    /// separator aren't preserved.
    @Indirect public var labelNumberFormat: TableCellFormatNumberFormatSchema?
    /// The spacing of the category labels. `auto_fit` lets the chart pick the spacing,
    /// `show_all` shows a label for every category, and `custom` shows every Nth label. `none`
    /// is never written.
    public var labelSpacing: ChartCategoryAxisLabelSpacingSchema?
    /// The text style of the axis labels, such as their font, size, and alignment.
    @Indirect public var labelTextStyle: ParagraphPropertiesSchema?
    /// The rotation of the axis's labels. The five straight-axis orientations correspond to
    /// rotations of 0, 45, 90, 270, and 315 degrees, `custom` carries any other rotation, and
    /// `parallel` and `perpendicular` apply to radar charts.
    public var labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether the category axis line itself is shown.
    public var showAxis: Bool?
    /// Whether each series' name is shown on the category axis of a clustered bar or column
    /// chart.
    public var showClusteredSeriesLabels: Bool?
    /// Whether the axis's tick labels are shown.
    public var showLabels: Bool?
    /// Whether the last category's label is always shown, even when `label_spacing` would skip
    /// it.
    public var showLastLabel: Bool?
    /// Whether a gridline is shown at each category division.
    public var showMajorGridlines: Bool?
    /// Whether major tick marks are shown along the axis.
    public var showMajorTickmarks: Bool?
    /// Whether minor tick marks are shown along the axis.
    public var showMinorTickmarks: Bool?
    /// Whether the axis title is shown.
    public var showTitle: Bool?
    /// The text of the axis title. Whether the title is shown is controlled separately by
    /// `show_title`.
    public var title: String?
    /// The text style of the axis title, such as its font, size, and alignment.
    @Indirect public var titleTextStyle: ParagraphPropertiesSchema?
    public var typeIdentifier: ChartCategoryAxisSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case labelCurrencyFormat = "label_currency_format"
        case labelDateFormat = "label_date_format"
        case labelDurationFormat = "label_duration_format"
        case labelFormatType = "label_format_type"
        case labelNumberFormat = "label_number_format"
        case labelSpacing = "label_spacing"
        case labelTextStyle = "label_text_style"
        case labelsOrientation = "labels_orientation"
        case presetIdentifier = "preset_identifier"
        case showAxis = "show_axis"
        case showClusteredSeriesLabels = "show_clustered_series_labels"
        case showLabels = "show_labels"
        case showLastLabel = "show_last_label"
        case showMajorGridlines = "show_major_gridlines"
        case showMajorTickmarks = "show_major_tickmarks"
        case showMinorTickmarks = "show_minor_tickmarks"
        case showTitle = "show_title"
        case title = "title"
        case titleTextStyle = "title_text_style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?, labelDateFormat: TableCellFormatDateTimeFormatSchema?, labelDurationFormat: TableCellFormatDurationFormatSchema?, labelFormatType: TableCellFormatFormatTypeSchema?, labelNumberFormat: TableCellFormatNumberFormatSchema?, labelSpacing: ChartCategoryAxisLabelSpacingSchema?, labelTextStyle: ParagraphPropertiesSchema?, labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?, presetIdentifier: String?, showAxis: Bool?, showClusteredSeriesLabels: Bool?, showLabels: Bool?, showLastLabel: Bool?, showMajorGridlines: Bool?, showMajorTickmarks: Bool?, showMinorTickmarks: Bool?, showTitle: Bool?, title: String?, titleTextStyle: ParagraphPropertiesSchema?, typeIdentifier: ChartCategoryAxisSchemaTypeIdentifier?, version: String?) {
        self.labelCurrencyFormat = labelCurrencyFormat
        self.labelDateFormat = labelDateFormat
        self.labelDurationFormat = labelDurationFormat
        self.labelFormatType = labelFormatType
        self.labelNumberFormat = labelNumberFormat
        self.labelSpacing = labelSpacing
        self.labelTextStyle = labelTextStyle
        self.labelsOrientation = labelsOrientation
        self.presetIdentifier = presetIdentifier
        self.showAxis = showAxis
        self.showClusteredSeriesLabels = showClusteredSeriesLabels
        self.showLabels = showLabels
        self.showLastLabel = showLastLabel
        self.showMajorGridlines = showMajorGridlines
        self.showMajorTickmarks = showMajorTickmarks
        self.showMinorTickmarks = showMinorTickmarks
        self.showTitle = showTitle
        self.title = title
        self.titleTextStyle = titleTextStyle
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartCategoryAxisSchema convenience initializers and mutators

public extension ChartCategoryAxisSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartCategoryAxisSchema.self, from: data)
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
        labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?? = nil,
        labelDateFormat: TableCellFormatDateTimeFormatSchema?? = nil,
        labelDurationFormat: TableCellFormatDurationFormatSchema?? = nil,
        labelFormatType: TableCellFormatFormatTypeSchema?? = nil,
        labelNumberFormat: TableCellFormatNumberFormatSchema?? = nil,
        labelSpacing: ChartCategoryAxisLabelSpacingSchema?? = nil,
        labelTextStyle: ParagraphPropertiesSchema?? = nil,
        labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?? = nil,
        presetIdentifier: String?? = nil,
        showAxis: Bool?? = nil,
        showClusteredSeriesLabels: Bool?? = nil,
        showLabels: Bool?? = nil,
        showLastLabel: Bool?? = nil,
        showMajorGridlines: Bool?? = nil,
        showMajorTickmarks: Bool?? = nil,
        showMinorTickmarks: Bool?? = nil,
        showTitle: Bool?? = nil,
        title: String?? = nil,
        titleTextStyle: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: ChartCategoryAxisSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartCategoryAxisSchema {
        return ChartCategoryAxisSchema(
            labelCurrencyFormat: labelCurrencyFormat ?? self.labelCurrencyFormat,
            labelDateFormat: labelDateFormat ?? self.labelDateFormat,
            labelDurationFormat: labelDurationFormat ?? self.labelDurationFormat,
            labelFormatType: labelFormatType ?? self.labelFormatType,
            labelNumberFormat: labelNumberFormat ?? self.labelNumberFormat,
            labelSpacing: labelSpacing ?? self.labelSpacing,
            labelTextStyle: labelTextStyle ?? self.labelTextStyle,
            labelsOrientation: labelsOrientation ?? self.labelsOrientation,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            showAxis: showAxis ?? self.showAxis,
            showClusteredSeriesLabels: showClusteredSeriesLabels ?? self.showClusteredSeriesLabels,
            showLabels: showLabels ?? self.showLabels,
            showLastLabel: showLastLabel ?? self.showLastLabel,
            showMajorGridlines: showMajorGridlines ?? self.showMajorGridlines,
            showMajorTickmarks: showMajorTickmarks ?? self.showMajorTickmarks,
            showMinorTickmarks: showMinorTickmarks ?? self.showMinorTickmarks,
            showTitle: showTitle ?? self.showTitle,
            title: title ?? self.title,
            titleTextStyle: titleTextStyle ?? self.titleTextStyle,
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
