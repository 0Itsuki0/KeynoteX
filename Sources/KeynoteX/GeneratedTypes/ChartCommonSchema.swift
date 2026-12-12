import Foundation

/// The properties shared by every kind of chart.
///
/// These are the data grid, the styling for each series, the ordered series styles in
/// `chart_colors`, the legend, and the title and caption from `TitleOwning` and
/// `CaptionOwning`. Axes come from `CategoryComparisonChart` or `CorrelationChart` instead.
/// When a chart is read, it takes its style from the theme's first chart style, and that
/// style supplies any styling the chart doesn't set. A chart uses the title as its own
/// built-in title and adopts `TitleOwning` alone rather than `PlaceableTitleOwning`, because
/// it lays out that title itself, and the format offers no placement control over it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartCommon for full
/// documentation.
///
/// A 3D area chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D area chart.
///
/// Keynote draws each series as a filled region against a shared category axis and value
/// axis.
///
/// A 3D horizontal bar chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D bar chart.
///
/// Keynote draws each series as horizontal bars against a shared category axis and value
/// axis.
///
/// An interactive horizontal bar chart, which shows one data set at a time.
///
/// You can step between the data sets. The interactive control, the position of the data set
/// name, and which data set is shown aren't included, so they take the default for this
/// chart type.
///
/// A bubble chart.
///
/// Keynote plots each data point against an X and a Y value axis, and its bubble area comes
/// from a third data value rather than a series setting. See `data.shared_xvalues` for how
/// the grid's rows or columns map onto each series.
///
/// An interactive bubble chart, which shows one data set at a time.
///
/// You can step between the data sets. Keynote lays out the series as a bubble chart; for
/// more information, see `data.shared_xvalues`. The interactive control, the position of the
/// data set name, and which data set is shown aren't included, so they take the default for
/// this chart type.
///
/// A 3D vertical column chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D column chart.
///
/// Keynote draws each series as vertical columns against a shared category axis and value
/// axis. A chart whose type this version of the format doesn't recognize is also written out
/// as a column chart.
///
/// An interactive vertical column chart, which shows one data set at a time.
///
/// You can step between the data sets. The interactive control, the position of the data set
/// name, and which data set is shown aren't included, so they take the default for this
/// chart type.
///
/// A donut chart.
///
/// Each series contributes one segment of the ring, sized by that series' first value;
/// Keynote doesn't show later values in a series. Donut charts have no categories and no
/// axes. The title, when shown, appears in the center of the ring.
///
/// An object with only the properties of ChartCommon.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `ChartCommon`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `ChartCommon`.
///
/// A 3D line chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D line chart.
///
/// Keynote draws each series as a line against a shared category axis and value axis.
///
/// A mixed chart, which draws individual series as columns, lines, or areas.
///
/// The series share a category axis and value axis, and each series picks its shape through
/// its `ChartSeries.mixed_series_type` value.
///
/// A 3D pie chart.
///
/// Like the 2D pie chart, it has no axes. 3D appearance settings such as rotation, depth,
/// lighting, and textures aren't included: rotation and depth take the default for this
/// chart type, and lighting and a textured series' fill come from the chart's style.
///
/// A pie chart.
///
/// Each series contributes one wedge, sized by that series' first value; Keynote doesn't
/// show later values in a series. Pie charts have no categories and no axes.
///
/// A radar chart.
///
/// Keynote arranges the categories radially around a center point and plots each series
/// against a shared radial value scale.
///
/// A scatter chart.
///
/// Keynote plots each data point against an X and a Y value axis rather than against a
/// category axis. See `data.shared_xvalues` for how the grid's rows or columns map onto each
/// series.
///
/// An interactive scatter chart, which shows one data set at a time.
///
/// You can step between the data sets. Keynote lays out the series as a scatter chart; for
/// more information, see `data.shared_xvalues`. The interactive control, the position of the
/// data set name, and which data set the reader shows aren't included, so they take the
/// default for this chart type.
///
/// A 3D stacked area chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D stacked area chart.
///
/// Keynote stacks each series' filled region on top of the one before it against a shared
/// category axis and value axis.
///
/// A 3D stacked horizontal bar chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D stacked bar chart.
///
/// Each series contributes a segment to a single horizontal bar for each category, which
/// Keynote measures against a shared value axis.
///
/// A 3D stacked vertical column chart.
///
/// 3D appearance settings such as rotation, depth, lighting, and textures aren't included:
/// rotation and depth take the default for this chart type, and lighting and a textured
/// series' fill come from the chart's style.
///
/// A 2D stacked column chart.
///
/// Each series contributes a segment to a single vertical column for each category, which
/// Keynote measures against a shared value axis.
///
/// A two-axis chart, which is a category chart with two independent value scales.
///
/// The two scales let Keynote measure different series against different value axes. It's
/// the only chart type that uses `value_axis_secondary`, and, like the mixed chart, it lets
/// each series pick its shape through its `ChartSeries.mixed_series_type` value.
// MARK: - ChartCommonSchema
public struct ChartCommonSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var area3Dchart: Area3DChartSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartCommonSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var areaChart: AreaChartSchema?
    @Indirect public var bar3Dchart: Bar3DChartSchema?
    @Indirect public var barChart: BarChartSchema?
    @Indirect public var barInteractiveChart: BarInteractiveChartSchema?
    @Indirect public var bubbleChart: BubbleChartSchema?
    @Indirect public var bubbleInteractiveChart: BubbleInteractiveChartSchema?
    @Indirect public var column3Dchart: Column3DChartSchema?
    @Indirect public var columnChart: ColumnChartSchema?
    @Indirect public var columnInteractiveChart: ColumnInteractiveChartSchema?
    @Indirect public var donutChart: DonutChartSchema?
    @Indirect public var genericChartCommon: GenericChartCommonSchema?
    @Indirect public var line3Dchart: Line3DChartSchema?
    @Indirect public var lineChart: LineChartSchema?
    @Indirect public var mixedChart: MixedChartSchema?
    @Indirect public var pie3Dchart: Pie3DChartSchema?
    @Indirect public var pieChart: PieChartSchema?
    @Indirect public var radarChart: RadarChartSchema?
    @Indirect public var scatterChart: ScatterChartSchema?
    @Indirect public var scatterInteractiveChart: ScatterInteractiveChartSchema?
    @Indirect public var stackedArea3Dchart: StackedArea3DChartSchema?
    @Indirect public var stackedAreaChart: StackedAreaChartSchema?
    @Indirect public var stackedBar3Dchart: StackedBar3DChartSchema?
    @Indirect public var stackedBarChart: StackedBarChartSchema?
    @Indirect public var stackedColumn3Dchart: StackedColumn3DChartSchema?
    @Indirect public var stackedColumnChart: StackedColumnChartSchema?
    @Indirect public var twoAxisChart: TwoAxisChartSchema?

    public enum CodingKeys: String, CodingKey {
        case area3Dchart = "area3Dchart"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case areaChart = "areaChart"
        case bar3Dchart = "bar3Dchart"
        case barChart = "barChart"
        case barInteractiveChart = "barInteractiveChart"
        case bubbleChart = "bubbleChart"
        case bubbleInteractiveChart = "bubbleInteractiveChart"
        case column3Dchart = "column3Dchart"
        case columnChart = "columnChart"
        case columnInteractiveChart = "columnInteractiveChart"
        case donutChart = "donutChart"
        case genericChartCommon = "genericChartCommon"
        case line3Dchart = "line3Dchart"
        case lineChart = "lineChart"
        case mixedChart = "mixedChart"
        case pie3Dchart = "pie3Dchart"
        case pieChart = "pieChart"
        case radarChart = "radarChart"
        case scatterChart = "scatterChart"
        case scatterInteractiveChart = "scatterInteractiveChart"
        case stackedArea3Dchart = "stackedArea3Dchart"
        case stackedAreaChart = "stackedAreaChart"
        case stackedBar3Dchart = "stackedBar3Dchart"
        case stackedBarChart = "stackedBarChart"
        case stackedColumn3Dchart = "stackedColumn3Dchart"
        case stackedColumnChart = "stackedColumnChart"
        case twoAxisChart = "twoAxisChart"
    }

    public init(area3Dchart: Area3DChartSchema?, presetIdentifier: String?, typeIdentifier: ChartCommonSchemaTypeIdentifier?, version: String?, areaChart: AreaChartSchema?, bar3Dchart: Bar3DChartSchema?, barChart: BarChartSchema?, barInteractiveChart: BarInteractiveChartSchema?, bubbleChart: BubbleChartSchema?, bubbleInteractiveChart: BubbleInteractiveChartSchema?, column3Dchart: Column3DChartSchema?, columnChart: ColumnChartSchema?, columnInteractiveChart: ColumnInteractiveChartSchema?, donutChart: DonutChartSchema?, genericChartCommon: GenericChartCommonSchema?, line3Dchart: Line3DChartSchema?, lineChart: LineChartSchema?, mixedChart: MixedChartSchema?, pie3Dchart: Pie3DChartSchema?, pieChart: PieChartSchema?, radarChart: RadarChartSchema?, scatterChart: ScatterChartSchema?, scatterInteractiveChart: ScatterInteractiveChartSchema?, stackedArea3Dchart: StackedArea3DChartSchema?, stackedAreaChart: StackedAreaChartSchema?, stackedBar3Dchart: StackedBar3DChartSchema?, stackedBarChart: StackedBarChartSchema?, stackedColumn3Dchart: StackedColumn3DChartSchema?, stackedColumnChart: StackedColumnChartSchema?, twoAxisChart: TwoAxisChartSchema?) {
        self.area3Dchart = area3Dchart
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.areaChart = areaChart
        self.bar3Dchart = bar3Dchart
        self.barChart = barChart
        self.barInteractiveChart = barInteractiveChart
        self.bubbleChart = bubbleChart
        self.bubbleInteractiveChart = bubbleInteractiveChart
        self.column3Dchart = column3Dchart
        self.columnChart = columnChart
        self.columnInteractiveChart = columnInteractiveChart
        self.donutChart = donutChart
        self.genericChartCommon = genericChartCommon
        self.line3Dchart = line3Dchart
        self.lineChart = lineChart
        self.mixedChart = mixedChart
        self.pie3Dchart = pie3Dchart
        self.pieChart = pieChart
        self.radarChart = radarChart
        self.scatterChart = scatterChart
        self.scatterInteractiveChart = scatterInteractiveChart
        self.stackedArea3Dchart = stackedArea3Dchart
        self.stackedAreaChart = stackedAreaChart
        self.stackedBar3Dchart = stackedBar3Dchart
        self.stackedBarChart = stackedBarChart
        self.stackedColumn3Dchart = stackedColumn3Dchart
        self.stackedColumnChart = stackedColumnChart
        self.twoAxisChart = twoAxisChart
    }
}

// MARK: ChartCommonSchema convenience initializers and mutators

public extension ChartCommonSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartCommonSchema.self, from: data)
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
        area3Dchart: Area3DChartSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartCommonSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        areaChart: AreaChartSchema?? = nil,
        bar3Dchart: Bar3DChartSchema?? = nil,
        barChart: BarChartSchema?? = nil,
        barInteractiveChart: BarInteractiveChartSchema?? = nil,
        bubbleChart: BubbleChartSchema?? = nil,
        bubbleInteractiveChart: BubbleInteractiveChartSchema?? = nil,
        column3Dchart: Column3DChartSchema?? = nil,
        columnChart: ColumnChartSchema?? = nil,
        columnInteractiveChart: ColumnInteractiveChartSchema?? = nil,
        donutChart: DonutChartSchema?? = nil,
        genericChartCommon: GenericChartCommonSchema?? = nil,
        line3Dchart: Line3DChartSchema?? = nil,
        lineChart: LineChartSchema?? = nil,
        mixedChart: MixedChartSchema?? = nil,
        pie3Dchart: Pie3DChartSchema?? = nil,
        pieChart: PieChartSchema?? = nil,
        radarChart: RadarChartSchema?? = nil,
        scatterChart: ScatterChartSchema?? = nil,
        scatterInteractiveChart: ScatterInteractiveChartSchema?? = nil,
        stackedArea3Dchart: StackedArea3DChartSchema?? = nil,
        stackedAreaChart: StackedAreaChartSchema?? = nil,
        stackedBar3Dchart: StackedBar3DChartSchema?? = nil,
        stackedBarChart: StackedBarChartSchema?? = nil,
        stackedColumn3Dchart: StackedColumn3DChartSchema?? = nil,
        stackedColumnChart: StackedColumnChartSchema?? = nil,
        twoAxisChart: TwoAxisChartSchema?? = nil
    ) -> ChartCommonSchema {
        return ChartCommonSchema(
            area3Dchart: area3Dchart ?? self.area3Dchart,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            areaChart: areaChart ?? self.areaChart,
            bar3Dchart: bar3Dchart ?? self.bar3Dchart,
            barChart: barChart ?? self.barChart,
            barInteractiveChart: barInteractiveChart ?? self.barInteractiveChart,
            bubbleChart: bubbleChart ?? self.bubbleChart,
            bubbleInteractiveChart: bubbleInteractiveChart ?? self.bubbleInteractiveChart,
            column3Dchart: column3Dchart ?? self.column3Dchart,
            columnChart: columnChart ?? self.columnChart,
            columnInteractiveChart: columnInteractiveChart ?? self.columnInteractiveChart,
            donutChart: donutChart ?? self.donutChart,
            genericChartCommon: genericChartCommon ?? self.genericChartCommon,
            line3Dchart: line3Dchart ?? self.line3Dchart,
            lineChart: lineChart ?? self.lineChart,
            mixedChart: mixedChart ?? self.mixedChart,
            pie3Dchart: pie3Dchart ?? self.pie3Dchart,
            pieChart: pieChart ?? self.pieChart,
            radarChart: radarChart ?? self.radarChart,
            scatterChart: scatterChart ?? self.scatterChart,
            scatterInteractiveChart: scatterInteractiveChart ?? self.scatterInteractiveChart,
            stackedArea3Dchart: stackedArea3Dchart ?? self.stackedArea3Dchart,
            stackedAreaChart: stackedAreaChart ?? self.stackedAreaChart,
            stackedBar3Dchart: stackedBar3Dchart ?? self.stackedBar3Dchart,
            stackedBarChart: stackedBarChart ?? self.stackedBarChart,
            stackedColumn3Dchart: stackedColumn3Dchart ?? self.stackedColumn3Dchart,
            stackedColumnChart: stackedColumnChart ?? self.stackedColumnChart,
            twoAxisChart: twoAxisChart ?? self.twoAxisChart
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
