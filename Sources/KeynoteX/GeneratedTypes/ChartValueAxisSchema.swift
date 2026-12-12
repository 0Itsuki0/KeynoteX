import Foundation

/// The primary value axis, which carries the numeric scale to measure the series against.
/// When omitted, the value axis keeps the appearance it inherits from the chart's style.
///
/// A numeric axis that a chart's values are measured against.
///
/// The same type serves every value axis a chart has, so a property takes effect only where
/// that axis supports it.
///
/// This type includes the properties of `ChartAxisCommon` and `ChartLabelFormatting`, as
/// does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartValueAxis for
/// full documentation.
///
/// The second value axis, used only by a two-axis chart that actually plots a series against
/// a second value scale. On any other chart type, this value doesn't have an effect.
///
/// The horizontal (X) value axis. When omitted, the X axis keeps the appearance it inherits
/// from the chart's style.
///
/// The vertical (Y) value axis. When omitted, the Y axis keeps the appearance it inherits
/// from the chart's style.
// MARK: - ChartValueAxisSchema
public struct ChartValueAxisSchema: Codable, Hashable, Equatable, Sendable {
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
    /// The text style of the axis labels, such as their font, size, and alignment.
    @Indirect public var labelTextStyle: ParagraphPropertiesSchema?
    /// The rotation of the axis's labels. The five straight-axis orientations correspond to
    /// rotations of 0, 45, 90, 270, and 315 degrees, `custom` carries any other rotation, and
    /// `parallel` and `perpendicular` apply to radar charts.
    public var labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?
    /// The upper bound of the axis, which must be above `min`. A date or duration bound takes
    /// effect but isn't written back out, so only a numeric bound is kept when Keynote exports
    /// the presentation. If it's omitted, the axis scales itself to the data.
    public var max: ChartDataChartDataValueSchema?
    /// The lower bound of the axis, which must be below `max`. A date or duration bound takes
    /// effect but isn't written back out, so only a numeric bound is kept when Keynote exports
    /// the presentation. If it's omitted, the axis scales itself to the data.
    public var min: ChartDataChartDataValueSchema?
    /// The number of powers of ten the axis is divided into, for logarithmic axes only. Omit it,
    /// or set it to 0, to let the chart choose the number automatically.
    public var numberOfDecades: Int?
    /// The number of major steps the axis is divided into, each marked by a major gridline. Omit
    /// it, or set it to 0, to let the chart choose the number of steps automatically.
    public var numberOfMajorGridlines: Int?
    /// The number of minor steps between each pair of major gridlines. Omit it, or set it to 0,
    /// to keep the chart's own minor spacing.
    public var numberOfMinorGridlines: Int?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The scale of the axis: `linear`, `log` for a logarithmic axis, or `percent`. If it's
    /// omitted, the scale is `linear`.
    public var scale: ChartValueAxisAxisScaleSchema?
    /// Whether the value axis line itself is shown.
    public var showAxis: Bool?
    /// Whether the axis's tick labels are shown.
    public var showLabels: Bool?
    /// Whether a gridline is shown at each major step of the axis.
    public var showMajorGridlines: Bool?
    /// Whether major tick marks are shown along the axis.
    public var showMajorTickmarks: Bool?
    /// Whether the label for the axis's lowest value is shown.
    public var showMinimumLabel: Bool?
    /// Whether minor gridlines are shown.
    public var showMinorGridlines: Bool?
    /// Whether minor tick marks are shown along the axis.
    public var showMinorTickmarks: Bool?
    /// Whether the axis title is shown.
    public var showTitle: Bool?
    /// The text of the axis title. Whether the title is shown is controlled separately by
    /// `show_title`.
    public var title: String?
    /// The text style of the axis title, such as its font, size, and alignment.
    @Indirect public var titleTextStyle: ParagraphPropertiesSchema?
    public let typeIdentifier: ChartValueAxisSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case labelCurrencyFormat = "label_currency_format"
        case labelDateFormat = "label_date_format"
        case labelDurationFormat = "label_duration_format"
        case labelFormatType = "label_format_type"
        case labelNumberFormat = "label_number_format"
        case labelTextStyle = "label_text_style"
        case labelsOrientation = "labels_orientation"
        case max = "max"
        case min = "min"
        case numberOfDecades = "number_of_decades"
        case numberOfMajorGridlines = "number_of_major_gridlines"
        case numberOfMinorGridlines = "number_of_minor_gridlines"
        case presetIdentifier = "preset_identifier"
        case scale = "scale"
        case showAxis = "show_axis"
        case showLabels = "show_labels"
        case showMajorGridlines = "show_major_gridlines"
        case showMajorTickmarks = "show_major_tickmarks"
        case showMinimumLabel = "show_minimum_label"
        case showMinorGridlines = "show_minor_gridlines"
        case showMinorTickmarks = "show_minor_tickmarks"
        case showTitle = "show_title"
        case title = "title"
        case titleTextStyle = "title_text_style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?, labelDateFormat: TableCellFormatDateTimeFormatSchema?, labelDurationFormat: TableCellFormatDurationFormatSchema?, labelFormatType: TableCellFormatFormatTypeSchema?, labelNumberFormat: TableCellFormatNumberFormatSchema?, labelTextStyle: ParagraphPropertiesSchema?, labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?, max: ChartDataChartDataValueSchema?, min: ChartDataChartDataValueSchema?, numberOfDecades: Int?, numberOfMajorGridlines: Int?, numberOfMinorGridlines: Int?, presetIdentifier: String?, scale: ChartValueAxisAxisScaleSchema?, showAxis: Bool?, showLabels: Bool?, showMajorGridlines: Bool?, showMajorTickmarks: Bool?, showMinimumLabel: Bool?, showMinorGridlines: Bool?, showMinorTickmarks: Bool?, showTitle: Bool?, title: String?, titleTextStyle: ParagraphPropertiesSchema?, typeIdentifier: ChartValueAxisSchemaTypeIdentifier?, version: String?) {
        self.labelCurrencyFormat = labelCurrencyFormat
        self.labelDateFormat = labelDateFormat
        self.labelDurationFormat = labelDurationFormat
        self.labelFormatType = labelFormatType
        self.labelNumberFormat = labelNumberFormat
        self.labelTextStyle = labelTextStyle
        self.labelsOrientation = labelsOrientation
        self.max = max
        self.min = min
        self.numberOfDecades = numberOfDecades
        self.numberOfMajorGridlines = numberOfMajorGridlines
        self.numberOfMinorGridlines = numberOfMinorGridlines
        self.presetIdentifier = presetIdentifier
        self.scale = scale
        self.showAxis = showAxis
        self.showLabels = showLabels
        self.showMajorGridlines = showMajorGridlines
        self.showMajorTickmarks = showMajorTickmarks
        self.showMinimumLabel = showMinimumLabel
        self.showMinorGridlines = showMinorGridlines
        self.showMinorTickmarks = showMinorTickmarks
        self.showTitle = showTitle
        self.title = title
        self.titleTextStyle = titleTextStyle
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartValueAxisSchema convenience initializers and mutators

public extension ChartValueAxisSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartValueAxisSchema.self, from: data)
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
        labelTextStyle: ParagraphPropertiesSchema?? = nil,
        labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?? = nil,
        max: ChartDataChartDataValueSchema?? = nil,
        min: ChartDataChartDataValueSchema?? = nil,
        numberOfDecades: Int?? = nil,
        numberOfMajorGridlines: Int?? = nil,
        numberOfMinorGridlines: Int?? = nil,
        presetIdentifier: String?? = nil,
        scale: ChartValueAxisAxisScaleSchema?? = nil,
        showAxis: Bool?? = nil,
        showLabels: Bool?? = nil,
        showMajorGridlines: Bool?? = nil,
        showMajorTickmarks: Bool?? = nil,
        showMinimumLabel: Bool?? = nil,
        showMinorGridlines: Bool?? = nil,
        showMinorTickmarks: Bool?? = nil,
        showTitle: Bool?? = nil,
        title: String?? = nil,
        titleTextStyle: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: ChartValueAxisSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartValueAxisSchema {
        return ChartValueAxisSchema(
            labelCurrencyFormat: labelCurrencyFormat ?? self.labelCurrencyFormat,
            labelDateFormat: labelDateFormat ?? self.labelDateFormat,
            labelDurationFormat: labelDurationFormat ?? self.labelDurationFormat,
            labelFormatType: labelFormatType ?? self.labelFormatType,
            labelNumberFormat: labelNumberFormat ?? self.labelNumberFormat,
            labelTextStyle: labelTextStyle ?? self.labelTextStyle,
            labelsOrientation: labelsOrientation ?? self.labelsOrientation,
            max: max ?? self.max,
            min: min ?? self.min,
            numberOfDecades: numberOfDecades ?? self.numberOfDecades,
            numberOfMajorGridlines: numberOfMajorGridlines ?? self.numberOfMajorGridlines,
            numberOfMinorGridlines: numberOfMinorGridlines ?? self.numberOfMinorGridlines,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            scale: scale ?? self.scale,
            showAxis: showAxis ?? self.showAxis,
            showLabels: showLabels ?? self.showLabels,
            showMajorGridlines: showMajorGridlines ?? self.showMajorGridlines,
            showMajorTickmarks: showMajorTickmarks ?? self.showMajorTickmarks,
            showMinimumLabel: showMinimumLabel ?? self.showMinimumLabel,
            showMinorGridlines: showMinorGridlines ?? self.showMinorGridlines,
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
