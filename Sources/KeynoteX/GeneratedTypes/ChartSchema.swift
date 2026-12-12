import Foundation

/// An object that plots a grid of data in a visual style such as column, pie, or scatter.
///
/// Write a chart as an object with a single key, which names its chart type, such as
/// `column` or `pie`, and holds that type's settings. The chart type decides only how
/// Keynote plots the series: every chart type uses the same chart data, so when you change a
/// chart's type, that change replots the existing series without rewriting the data.
///
/// This type includes the properties of `CanvasObject`, as does every other type that adopts
/// it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Chart for full
/// documentation.
///
/// A line chart with the region between the line and the axis filled, one region for each
/// series.
///
/// A 3D area chart.
///
/// Values as horizontal bars, one bar for each series within each category.
///
/// A 3D bar chart.
///
/// An interactive bar chart, which shows one data set at a time.
///
/// A scatter chart whose third value sets the area of each point.
///
/// An interactive bubble chart, which shows one data set at a time.
///
/// Values as vertical bars, one bar for each series within each category.
///
/// A 3D column chart.
///
/// An interactive column chart, which shows one data set at a time.
///
/// A pie chart that appears as a ring with an open center.
///
/// Values as points joined by a line, with one line for each series.
///
/// A 3D line chart.
///
/// A mixed chart.
///
/// Each series can appear as columns, as a line, or as an area. For more information on
/// mixed charts, see `ChartSeries.mixed_series_type`.
///
/// One series as wedges of a circle, with each wedge sized by its share of the total.
///
/// A 3D pie chart.
///
/// Categories that appear around a circle, with each series appearing as a closed outline
/// through its values.
///
/// Each series appears as a plot of pairs of X and Y values against two value axes, rather
/// than against categories.
///
/// An interactive scatter chart, which shows one data set at a time.
///
/// Filled regions that stack on one another, so the outer edge is the category total.
///
/// A 3D stacked area chart.
///
/// Horizontal bars with series that stack end to end, so each bar's length is the category
/// total.
///
/// A 3D stacked bar chart.
///
/// Vertical bars with series that stack end to end, so each column's height is the category
/// total.
///
/// A 3D stacked column chart.
///
/// A two-axis chart.
///
/// This type of chart plots each series against either the primary or the secondary value
/// axis; for more information about axes, see `ChartSeries.y_axis_selection`. Each series
/// can appear as columns, as a line, or as an area. For more information, see
/// `ChartSeries.mixed_series_type`.
// MARK: - ChartSchema
public struct ChartSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var area: AreaChartSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var area3D: Area3DChartSchema?
    @Indirect public var bar: BarChartSchema?
    @Indirect public var bar3D: Bar3DChartSchema?
    @Indirect public var barInteractive: BarInteractiveChartSchema?
    @Indirect public var bubble: BubbleChartSchema?
    @Indirect public var bubbleInteractive: BubbleInteractiveChartSchema?
    @Indirect public var column: ColumnChartSchema?
    @Indirect public var column3D: Column3DChartSchema?
    @Indirect public var columnInteractive: ColumnInteractiveChartSchema?
    @Indirect public var donut: DonutChartSchema?
    @Indirect public var line: LineChartSchema?
    @Indirect public var line3D: Line3DChartSchema?
    @Indirect public var mixed: MixedChartSchema?
    @Indirect public var pie: PieChartSchema?
    @Indirect public var pie3D: Pie3DChartSchema?
    @Indirect public var radar: RadarChartSchema?
    @Indirect public var scatter: ScatterChartSchema?
    @Indirect public var scatterInteractive: ScatterInteractiveChartSchema?
    @Indirect public var stackedArea: StackedAreaChartSchema?
    @Indirect public var stackedArea3D: StackedArea3DChartSchema?
    @Indirect public var stackedBar: StackedBarChartSchema?
    @Indirect public var stackedBar3D: StackedBar3DChartSchema?
    @Indirect public var stackedColumn: StackedColumnChartSchema?
    @Indirect public var stackedColumn3D: StackedColumn3DChartSchema?
    @Indirect public var twoAxis: TwoAxisChartSchema?

    public enum CodingKeys: String, CodingKey {
        case area = "area"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case area3D = "area_3d"
        case bar = "bar"
        case bar3D = "bar_3d"
        case barInteractive = "bar_interactive"
        case bubble = "bubble"
        case bubbleInteractive = "bubble_interactive"
        case column = "column"
        case column3D = "column_3d"
        case columnInteractive = "column_interactive"
        case donut = "donut"
        case line = "line"
        case line3D = "line_3d"
        case mixed = "mixed"
        case pie = "pie"
        case pie3D = "pie_3d"
        case radar = "radar"
        case scatter = "scatter"
        case scatterInteractive = "scatter_interactive"
        case stackedArea = "stacked_area"
        case stackedArea3D = "stacked_area_3d"
        case stackedBar = "stacked_bar"
        case stackedBar3D = "stacked_bar_3d"
        case stackedColumn = "stacked_column"
        case stackedColumn3D = "stacked_column_3d"
        case twoAxis = "two_axis"
    }

    public init(area: AreaChartSchema?, presetIdentifier: String?, typeIdentifier: ChartSchemaTypeIdentifier?, version: String?, area3D: Area3DChartSchema?, bar: BarChartSchema?, bar3D: Bar3DChartSchema?, barInteractive: BarInteractiveChartSchema?, bubble: BubbleChartSchema?, bubbleInteractive: BubbleInteractiveChartSchema?, column: ColumnChartSchema?, column3D: Column3DChartSchema?, columnInteractive: ColumnInteractiveChartSchema?, donut: DonutChartSchema?, line: LineChartSchema?, line3D: Line3DChartSchema?, mixed: MixedChartSchema?, pie: PieChartSchema?, pie3D: Pie3DChartSchema?, radar: RadarChartSchema?, scatter: ScatterChartSchema?, scatterInteractive: ScatterInteractiveChartSchema?, stackedArea: StackedAreaChartSchema?, stackedArea3D: StackedArea3DChartSchema?, stackedBar: StackedBarChartSchema?, stackedBar3D: StackedBar3DChartSchema?, stackedColumn: StackedColumnChartSchema?, stackedColumn3D: StackedColumn3DChartSchema?, twoAxis: TwoAxisChartSchema?) {
        self.area = area
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.area3D = area3D
        self.bar = bar
        self.bar3D = bar3D
        self.barInteractive = barInteractive
        self.bubble = bubble
        self.bubbleInteractive = bubbleInteractive
        self.column = column
        self.column3D = column3D
        self.columnInteractive = columnInteractive
        self.donut = donut
        self.line = line
        self.line3D = line3D
        self.mixed = mixed
        self.pie = pie
        self.pie3D = pie3D
        self.radar = radar
        self.scatter = scatter
        self.scatterInteractive = scatterInteractive
        self.stackedArea = stackedArea
        self.stackedArea3D = stackedArea3D
        self.stackedBar = stackedBar
        self.stackedBar3D = stackedBar3D
        self.stackedColumn = stackedColumn
        self.stackedColumn3D = stackedColumn3D
        self.twoAxis = twoAxis
    }
}

// MARK: ChartSchema convenience initializers and mutators

public extension ChartSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartSchema.self, from: data)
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
        area: AreaChartSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        area3D: Area3DChartSchema?? = nil,
        bar: BarChartSchema?? = nil,
        bar3D: Bar3DChartSchema?? = nil,
        barInteractive: BarInteractiveChartSchema?? = nil,
        bubble: BubbleChartSchema?? = nil,
        bubbleInteractive: BubbleInteractiveChartSchema?? = nil,
        column: ColumnChartSchema?? = nil,
        column3D: Column3DChartSchema?? = nil,
        columnInteractive: ColumnInteractiveChartSchema?? = nil,
        donut: DonutChartSchema?? = nil,
        line: LineChartSchema?? = nil,
        line3D: Line3DChartSchema?? = nil,
        mixed: MixedChartSchema?? = nil,
        pie: PieChartSchema?? = nil,
        pie3D: Pie3DChartSchema?? = nil,
        radar: RadarChartSchema?? = nil,
        scatter: ScatterChartSchema?? = nil,
        scatterInteractive: ScatterInteractiveChartSchema?? = nil,
        stackedArea: StackedAreaChartSchema?? = nil,
        stackedArea3D: StackedArea3DChartSchema?? = nil,
        stackedBar: StackedBarChartSchema?? = nil,
        stackedBar3D: StackedBar3DChartSchema?? = nil,
        stackedColumn: StackedColumnChartSchema?? = nil,
        stackedColumn3D: StackedColumn3DChartSchema?? = nil,
        twoAxis: TwoAxisChartSchema?? = nil
    ) -> ChartSchema {
        return ChartSchema(
            area: area ?? self.area,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            area3D: area3D ?? self.area3D,
            bar: bar ?? self.bar,
            bar3D: bar3D ?? self.bar3D,
            barInteractive: barInteractive ?? self.barInteractive,
            bubble: bubble ?? self.bubble,
            bubbleInteractive: bubbleInteractive ?? self.bubbleInteractive,
            column: column ?? self.column,
            column3D: column3D ?? self.column3D,
            columnInteractive: columnInteractive ?? self.columnInteractive,
            donut: donut ?? self.donut,
            line: line ?? self.line,
            line3D: line3D ?? self.line3D,
            mixed: mixed ?? self.mixed,
            pie: pie ?? self.pie,
            pie3D: pie3D ?? self.pie3D,
            radar: radar ?? self.radar,
            scatter: scatter ?? self.scatter,
            scatterInteractive: scatterInteractive ?? self.scatterInteractive,
            stackedArea: stackedArea ?? self.stackedArea,
            stackedArea3D: stackedArea3D ?? self.stackedArea3D,
            stackedBar: stackedBar ?? self.stackedBar,
            stackedBar3D: stackedBar3D ?? self.stackedBar3D,
            stackedColumn: stackedColumn ?? self.stackedColumn,
            stackedColumn3D: stackedColumn3D ?? self.stackedColumn3D,
            twoAxis: twoAxis ?? self.twoAxis
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
