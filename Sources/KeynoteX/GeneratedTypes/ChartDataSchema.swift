import Foundation

/// The chart's data grid, together with its plot direction and data-source mode. This data
/// replaces the placeholder data a new chart starts with; when omitted, that placeholder
/// data remains.
///
/// The chart's data as a grid of cells, together with how that grid maps onto the chart.
///
/// `plot_direction` decides whether the grid's rows or its columns become the series; the
/// labels along the other direction name the categories.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartData for full
/// documentation.
// MARK: - ChartDataSchema
public struct ChartDataSchema: Codable, Hashable, Equatable, Sendable {
    /// The source of the chart's data. Only `chart_data_grid` is supported: that is the value
    /// always written, and any other value is ignored, so the grid in `rows` is used either way.
    public var chartDataSource: ChartDataChartDataSourceSchema
    /// The names of the grid's columns. The number of columns comes from the longest row of
    /// `rows`, so extra names are dropped and missing names become empty.
    public var columnLabels: [String]?
    /// Whether the rows or the columns of the data grid become the chart's series. When omitted,
    /// the direction preferred by the chart type is kept.
    public var plotDirection: ChartDataPlotDirectionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The names of the grid's rows. The number of rows comes from `rows`, so extra names are
    /// dropped and missing names become empty.
    public var rowLabels: [String]?
    /// The grid's data rows. The grid is made rectangular: it takes the length of the longest
    /// row, and shorter rows are padded with empty cells. When `rows` is empty or omitted, the
    /// chart keeps the placeholder data it was created with.
    public var rows: [ChartDataChartDataRowSchema]?
    /// Whether the grid's first row or column holds the X values every series shares. It's
    /// `true` by default; when `false`, each series carries its own X values. Y values, and a
    /// bubble series' size values, follow in either case. Only scatter and bubble charts use it;
    /// other chart types ignore it.
    public var sharedXvalues: Bool?
    public var typeIdentifier: ChartDataSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case chartDataSource = "chart_data_source"
        case columnLabels = "column_labels"
        case plotDirection = "plot_direction"
        case presetIdentifier = "preset_identifier"
        case rowLabels = "row_labels"
        case rows = "rows"
        case sharedXvalues = "shared_xvalues"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(chartDataSource: ChartDataChartDataSourceSchema, columnLabels: [String]?, plotDirection: ChartDataPlotDirectionSchema?, presetIdentifier: String?, rowLabels: [String]?, rows: [ChartDataChartDataRowSchema]?, sharedXvalues: Bool?, typeIdentifier: ChartDataSchemaTypeIdentifier?, version: String?) {
        self.chartDataSource = chartDataSource
        self.columnLabels = columnLabels
        self.plotDirection = plotDirection
        self.presetIdentifier = presetIdentifier
        self.rowLabels = rowLabels
        self.rows = rows
        self.sharedXvalues = sharedXvalues
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartDataSchema convenience initializers and mutators

public extension ChartDataSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartDataSchema.self, from: data)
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
        chartDataSource: ChartDataChartDataSourceSchema? = nil,
        columnLabels: [String]?? = nil,
        plotDirection: ChartDataPlotDirectionSchema?? = nil,
        presetIdentifier: String?? = nil,
        rowLabels: [String]?? = nil,
        rows: [ChartDataChartDataRowSchema]?? = nil,
        sharedXvalues: Bool?? = nil,
        typeIdentifier: ChartDataSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartDataSchema {
        return ChartDataSchema(
            chartDataSource: chartDataSource ?? self.chartDataSource,
            columnLabels: columnLabels ?? self.columnLabels,
            plotDirection: plotDirection ?? self.plotDirection,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rowLabels: rowLabels ?? self.rowLabels,
            rows: rows ?? self.rows,
            sharedXvalues: sharedXvalues ?? self.sharedXvalues,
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
