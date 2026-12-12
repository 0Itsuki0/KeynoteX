import Foundation

/// An interactive vertical column chart, which shows one data set at a time.
///
/// You can step between the data sets. The interactive control, the position of the data set
/// name, and which data set is shown aren't included, so they take the default for this
/// chart type.
///
/// This type includes the properties of `CanvasObject`, `CategoryComparisonChart`, and
/// `ChartCommon`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ColumnInteractiveChart
/// for full documentation.
// MARK: - ColumnInteractiveChartSchema
public struct ColumnInteractiveChartSchema: Codable, Hashable, Equatable, Sendable {
    /// A Boolean value that indicates whether the object's width-to-height ratio is locked when
    /// the object resizes. The lock doesn't constrain the `geometry` property. If this property
    /// is absent, images, movies, and groups default to `true`, and other objects to `false`.
    public var aspectRatioLocked: Bool?
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The category axis, along which Keynote lays out the chart's categories. When omitted, the
    /// category axis keeps the appearance it inherits from the chart's style.
    @Indirect public var categoryAxis: ChartCategoryAxisSchema?
    /// The chart's ordered series styles. A series takes the entry at its own position, and the
    /// chart's style supplies any position without an entry or with an empty one, so the list
    /// doesn't wrap. Entries past the last series also remain. Keynote reads one entry for each
    /// series style in the chart's style and ignores any further entries.
    public var chartColors: [ChartCommonChartColorSchema]?
    /// The chart's data grid, together with its plot direction and data-source mode. This data
    /// replaces the placeholder data a new chart starts with; when omitted, that placeholder
    /// data remains.
    @Indirect public var data: ChartDataSchema?
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// The placement and label text style of the chart's legend. This value doesn't control
    /// whether the legend appears (see `show_legend`), and it only applies to a chart that has a
    /// legend.
    @Indirect public var legend: ChartLegendSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The styling and label formatting for individual data series. Each entry applies to the
    /// series named by its `ChartSeries.series_index`, or to the series at the same position
    /// when `ChartSeries.series_index` is omitted; entries that don't correspond to a series in
    /// the data don't have an effect.
    public var series: [ChartSeriesSchema]?
    /// A Boolean value that indicates whether the chart's legend appears. This value is
    /// independent of the `legend` property, which sets the legend's placement and text style
    /// rather than its visibility.
    public var showLegend: Bool?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    public let typeIdentifier: ColumnInteractiveChartSchemaTypeIdentifier?
    /// The primary value axis, which carries the numeric scale to measure the series against.
    /// When omitted, the value axis keeps the appearance it inherits from the chart's style.
    @Indirect public var valueAxis: ChartValueAxisSchema?
    /// The second value axis, used only by a two-axis chart that actually plots a series against
    /// a second value scale. On any other chart type, this value doesn't have an effect.
    @Indirect public var valueAxisSecondary: ChartValueAxisSchema?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case categoryAxis = "category_axis"
        case chartColors = "chart_colors"
        case data = "data"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case legend = "legend"
        case presetIdentifier = "preset_identifier"
        case series = "series"
        case showLegend = "show_legend"
        case title = "title"
        case typeIdentifier = "type_identifier"
        case valueAxis = "value_axis"
        case valueAxisSecondary = "value_axis_secondary"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, categoryAxis: ChartCategoryAxisSchema?, chartColors: [ChartCommonChartColorSchema]?, data: ChartDataSchema?, description: String?, geometry: GeometrySchema?, identifier: String?, legend: ChartLegendSchema?, presetIdentifier: String?, series: [ChartSeriesSchema]?, showLegend: Bool?, title: LabelSchema?, typeIdentifier: ColumnInteractiveChartSchemaTypeIdentifier?, valueAxis: ChartValueAxisSchema?, valueAxisSecondary: ChartValueAxisSchema?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.categoryAxis = categoryAxis
        self.chartColors = chartColors
        self.data = data
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.legend = legend
        self.presetIdentifier = presetIdentifier
        self.series = series
        self.showLegend = showLegend
        self.title = title
        self.typeIdentifier = typeIdentifier
        self.valueAxis = valueAxis
        self.valueAxisSecondary = valueAxisSecondary
        self.version = version
    }
}

// MARK: ColumnInteractiveChartSchema convenience initializers and mutators

public extension ColumnInteractiveChartSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ColumnInteractiveChartSchema.self, from: data)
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
        categoryAxis: ChartCategoryAxisSchema?? = nil,
        chartColors: [ChartCommonChartColorSchema]?? = nil,
        data: ChartDataSchema?? = nil,
        description: String?? = nil,
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        legend: ChartLegendSchema?? = nil,
        presetIdentifier: String?? = nil,
        series: [ChartSeriesSchema]?? = nil,
        showLegend: Bool?? = nil,
        title: LabelSchema?? = nil,
        typeIdentifier: ColumnInteractiveChartSchemaTypeIdentifier?? = nil,
        valueAxis: ChartValueAxisSchema?? = nil,
        valueAxisSecondary: ChartValueAxisSchema?? = nil,
        version: String?? = nil
    ) -> ColumnInteractiveChartSchema {
        return ColumnInteractiveChartSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            categoryAxis: categoryAxis ?? self.categoryAxis,
            chartColors: chartColors ?? self.chartColors,
            data: data ?? self.data,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            legend: legend ?? self.legend,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            series: series ?? self.series,
            showLegend: showLegend ?? self.showLegend,
            title: title ?? self.title,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            valueAxis: valueAxis ?? self.valueAxis,
            valueAxisSecondary: valueAxisSecondary ?? self.valueAxisSecondary,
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
