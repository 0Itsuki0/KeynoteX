import Foundation

/// The appearance and label formatting of one of a chart's data series.
///
/// It covers the series' fill, stroke, data symbols, connecting line, and value labels; the
/// plotted values come from the chart's data grid. Many properties apply only to certain
/// chart types and are ignored on the rest.
///
/// This type includes the properties of `ChartLabelFormatting`, as does every other type
/// that adopts it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartSeries for full
/// documentation.
// MARK: - ChartSeriesSchema
public struct ChartSeriesSchema: Codable, Hashable, Equatable, Sendable {
    /// The style of the line joining this series' data points: `none`, `straight`, or `curved`.
    /// It applies only to series that draw a joining line, such as line, scatter, bubble, and
    /// radar series.
    public var connectionLineType: ChartSeriesConnectionLineTypeSchema?
    @Indirect public var fill: CharacterFillClass?
    /// The rules that derive the data symbol or series fill from another of the series' colors
    /// instead of an explicit fill.
    public var fillReuseRules: [ChartSeriesFillReuseRuleSchema]?
    /// The alpha applied to the series stroke color to derive the series fill when
    /// `fill_reuse_rules` contains `series_fill_use_series_stroke`. It's ignored otherwise.
    public var fillUseSeriesStrokeAlphaMultiplier: Double?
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
    /// The shape of this series on a mixed or two-axis chart: columns, a line, or an area. It's
    /// ignored by other chart types.
    public var mixedSeriesType: ChartSeriesMixedSeriesTypeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The zero-based index of the data series this entry applies to. If it's omitted, the
    /// entry's own position in the series array is used; an entry whose index is negative or
    /// past the last series in the data is ignored rather than treated as an error.
    public var seriesIndex: Int?
    /// Whether a bubble chart shows a bubble for a negative value, sized from the value's
    /// magnitude. When it's `false`, negative values aren't plotted. It's ignored by other chart
    /// types.
    public var showNegativeData: Bool?
    /// Whether each data point in this series is labeled with its value.
    public var showValueLabels: Bool?
    /// The stroke of the series' line, or of the border of its bars, columns, or wedges. Bubble
    /// series have no such stroke (see `symbol_stroke` instead): a stroke supplied for one is
    /// ignored and isn't preserved.
    public var stroke: StrokeSchema?
    @Indirect public var symbolFill: CharacterFillClass?
    /// The size of the data symbols drawn at each data point, in points. Bubble series have no
    /// data symbol size, because a bubble is sized from its data value; a size of `0` is treated
    /// as unset and isn't preserved.
    public var symbolSize: Double?
    /// The stroke of the data symbols drawn at each data point. It applies only to series that
    /// draw data symbols, which for this purpose include bubbles.
    public var symbolStroke: StrokeSchema?
    /// The shape of the data symbol drawn at each data point, or `none` for no data symbol. Data
    /// symbols exist only on 2D line, area, scatter, radar, and mixed line or area series, not
    /// on bubble or 3D series. Setting any shape other than `none` also turns data symbols on.
    public var symbolType: ChartSeriesSeriesSymbolTypeSchema?
    public let typeIdentifier: ChartSeriesSchemaTypeIdentifier?
    /// The text style of value labels drawn outside the series element.
    @Indirect public var valueLabelOutsideTextStyle: ParagraphPropertiesSchema?
    /// The position of a data point's value label relative to the point. Not every chart type
    /// offers every position, and a position that isn't one of the values listed here isn't
    /// preserved.
    public var valueLabelPosition: ChartSeriesSeriesValueLabelPositionSchema?
    /// The text style of value labels drawn inside the series element.
    @Indirect public var valueLabelTextStyle: ParagraphPropertiesSchema?
    /// The values of a data point that appear in its value label on a bubble or scatter chart.
    /// It's ignored by other chart types; combinations other than the ones listed here aren't
    /// preserved.
    public var valueLabelsSelection: ChartSeriesValueLabelsSelectionSchema?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The value axis this series is plotted against on a two-axis chart: `0` for the primary
    /// axis and `1` for the secondary axis. It's ignored by other chart types. It's always
    /// written for a two-axis chart, including 0, because omitting the key leaves the series on
    /// its default axis, which is the secondary axis for every series after the first.
    public var yAxisSelection: Int?

    public enum CodingKeys: String, CodingKey {
        case connectionLineType = "connection_line_type"
        case fill = "fill"
        case fillReuseRules = "fill_reuse_rules"
        case fillUseSeriesStrokeAlphaMultiplier = "fill_use_series_stroke_alpha_multiplier"
        case labelCurrencyFormat = "label_currency_format"
        case labelDateFormat = "label_date_format"
        case labelDurationFormat = "label_duration_format"
        case labelFormatType = "label_format_type"
        case labelNumberFormat = "label_number_format"
        case mixedSeriesType = "mixed_series_type"
        case presetIdentifier = "preset_identifier"
        case seriesIndex = "series_index"
        case showNegativeData = "show_negative_data"
        case showValueLabels = "show_value_labels"
        case stroke = "stroke"
        case symbolFill = "symbol_fill"
        case symbolSize = "symbol_size"
        case symbolStroke = "symbol_stroke"
        case symbolType = "symbol_type"
        case typeIdentifier = "type_identifier"
        case valueLabelOutsideTextStyle = "value_label_outside_text_style"
        case valueLabelPosition = "value_label_position"
        case valueLabelTextStyle = "value_label_text_style"
        case valueLabelsSelection = "value_labels_selection"
        case version = "version"
        case yAxisSelection = "y_axis_selection"
    }

    public init(connectionLineType: ChartSeriesConnectionLineTypeSchema?, fill: CharacterFillClass?, fillReuseRules: [ChartSeriesFillReuseRuleSchema]?, fillUseSeriesStrokeAlphaMultiplier: Double?, labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?, labelDateFormat: TableCellFormatDateTimeFormatSchema?, labelDurationFormat: TableCellFormatDurationFormatSchema?, labelFormatType: TableCellFormatFormatTypeSchema?, labelNumberFormat: TableCellFormatNumberFormatSchema?, mixedSeriesType: ChartSeriesMixedSeriesTypeSchema?, presetIdentifier: String?, seriesIndex: Int?, showNegativeData: Bool?, showValueLabels: Bool?, stroke: StrokeSchema?, symbolFill: CharacterFillClass?, symbolSize: Double?, symbolStroke: StrokeSchema?, symbolType: ChartSeriesSeriesSymbolTypeSchema?, typeIdentifier: ChartSeriesSchemaTypeIdentifier?, valueLabelOutsideTextStyle: ParagraphPropertiesSchema?, valueLabelPosition: ChartSeriesSeriesValueLabelPositionSchema?, valueLabelTextStyle: ParagraphPropertiesSchema?, valueLabelsSelection: ChartSeriesValueLabelsSelectionSchema?, version: String?, yAxisSelection: Int?) {
        self.connectionLineType = connectionLineType
        self.fill = fill
        self.fillReuseRules = fillReuseRules
        self.fillUseSeriesStrokeAlphaMultiplier = fillUseSeriesStrokeAlphaMultiplier
        self.labelCurrencyFormat = labelCurrencyFormat
        self.labelDateFormat = labelDateFormat
        self.labelDurationFormat = labelDurationFormat
        self.labelFormatType = labelFormatType
        self.labelNumberFormat = labelNumberFormat
        self.mixedSeriesType = mixedSeriesType
        self.presetIdentifier = presetIdentifier
        self.seriesIndex = seriesIndex
        self.showNegativeData = showNegativeData
        self.showValueLabels = showValueLabels
        self.stroke = stroke
        self.symbolFill = symbolFill
        self.symbolSize = symbolSize
        self.symbolStroke = symbolStroke
        self.symbolType = symbolType
        self.typeIdentifier = typeIdentifier
        self.valueLabelOutsideTextStyle = valueLabelOutsideTextStyle
        self.valueLabelPosition = valueLabelPosition
        self.valueLabelTextStyle = valueLabelTextStyle
        self.valueLabelsSelection = valueLabelsSelection
        self.version = version
        self.yAxisSelection = yAxisSelection
    }
}

// MARK: ChartSeriesSchema convenience initializers and mutators

public extension ChartSeriesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartSeriesSchema.self, from: data)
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
        connectionLineType: ChartSeriesConnectionLineTypeSchema?? = nil,
        fill: CharacterFillClass?? = nil,
        fillReuseRules: [ChartSeriesFillReuseRuleSchema]?? = nil,
        fillUseSeriesStrokeAlphaMultiplier: Double?? = nil,
        labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?? = nil,
        labelDateFormat: TableCellFormatDateTimeFormatSchema?? = nil,
        labelDurationFormat: TableCellFormatDurationFormatSchema?? = nil,
        labelFormatType: TableCellFormatFormatTypeSchema?? = nil,
        labelNumberFormat: TableCellFormatNumberFormatSchema?? = nil,
        mixedSeriesType: ChartSeriesMixedSeriesTypeSchema?? = nil,
        presetIdentifier: String?? = nil,
        seriesIndex: Int?? = nil,
        showNegativeData: Bool?? = nil,
        showValueLabels: Bool?? = nil,
        stroke: StrokeSchema?? = nil,
        symbolFill: CharacterFillClass?? = nil,
        symbolSize: Double?? = nil,
        symbolStroke: StrokeSchema?? = nil,
        symbolType: ChartSeriesSeriesSymbolTypeSchema?? = nil,
        typeIdentifier: ChartSeriesSchemaTypeIdentifier?? = nil,
        valueLabelOutsideTextStyle: ParagraphPropertiesSchema?? = nil,
        valueLabelPosition: ChartSeriesSeriesValueLabelPositionSchema?? = nil,
        valueLabelTextStyle: ParagraphPropertiesSchema?? = nil,
        valueLabelsSelection: ChartSeriesValueLabelsSelectionSchema?? = nil,
        version: String?? = nil,
        yAxisSelection: Int?? = nil
    ) -> ChartSeriesSchema {
        return ChartSeriesSchema(
            connectionLineType: connectionLineType ?? self.connectionLineType,
            fill: fill ?? self.fill,
            fillReuseRules: fillReuseRules ?? self.fillReuseRules,
            fillUseSeriesStrokeAlphaMultiplier: fillUseSeriesStrokeAlphaMultiplier ?? self.fillUseSeriesStrokeAlphaMultiplier,
            labelCurrencyFormat: labelCurrencyFormat ?? self.labelCurrencyFormat,
            labelDateFormat: labelDateFormat ?? self.labelDateFormat,
            labelDurationFormat: labelDurationFormat ?? self.labelDurationFormat,
            labelFormatType: labelFormatType ?? self.labelFormatType,
            labelNumberFormat: labelNumberFormat ?? self.labelNumberFormat,
            mixedSeriesType: mixedSeriesType ?? self.mixedSeriesType,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            seriesIndex: seriesIndex ?? self.seriesIndex,
            showNegativeData: showNegativeData ?? self.showNegativeData,
            showValueLabels: showValueLabels ?? self.showValueLabels,
            stroke: stroke ?? self.stroke,
            symbolFill: symbolFill ?? self.symbolFill,
            symbolSize: symbolSize ?? self.symbolSize,
            symbolStroke: symbolStroke ?? self.symbolStroke,
            symbolType: symbolType ?? self.symbolType,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            valueLabelOutsideTextStyle: valueLabelOutsideTextStyle ?? self.valueLabelOutsideTextStyle,
            valueLabelPosition: valueLabelPosition ?? self.valueLabelPosition,
            valueLabelTextStyle: valueLabelTextStyle ?? self.valueLabelTextStyle,
            valueLabelsSelection: valueLabelsSelection ?? self.valueLabelsSelection,
            version: version ?? self.version,
            yAxisSelection: yAxisSelection ?? self.yAxisSelection
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
