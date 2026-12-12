import Foundation

/// The formatting of a chart element's numeric labels.
///
/// It's flattened into `ChartValueAxis`, `ChartCategoryAxis`, and `ChartSeries`.
/// `label_format_type` selects which of the format properties applies. A prefix or suffix, a
/// fraction accuracy, and a custom format string aren't preserved.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartLabelFormatting
/// for full documentation.
///
/// The axis along which a chart's categories are laid out, on the chart types that have
/// one.
///
/// Pie, donut, scatter, and bubble charts have no category axis. A category axis describes
/// only its own appearance; the category names themselves come from the data grid's row or
/// column labels, whichever `ChartData.plot_direction` leaves as the category direction.
///
/// The appearance and label formatting of one of a chart's data series.
///
/// It covers the series' fill, stroke, data symbols, connecting line, and value labels; the
/// plotted values come from the chart's data grid. Many properties apply only to certain
/// chart types and are ignored on the rest.
///
/// A numeric axis that a chart's values are measured against.
///
/// The same type serves every value axis a chart has, so a property takes effect only where
/// that axis supports it.
///
/// An object with only the properties of ChartLabelFormatting.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `ChartLabelFormatting`, though, so this
/// object never appears in a document; its properties appear only as part of the types that
/// adopt `ChartLabelFormatting`.
// MARK: - ChartLabelFormattingSchema
public struct ChartLabelFormattingSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var chartCategoryAxis: ChartCategoryAxisSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ChartLabelFormattingSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var chartSeries: ChartSeriesSchema?
    @Indirect public var chartValueAxis: ChartValueAxisSchema?
    @Indirect public var genericChartLabelFormatting: GenericChartLabelFormattingSchema?

    public enum CodingKeys: String, CodingKey {
        case chartCategoryAxis = "chartCategoryAxis"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case chartSeries = "chartSeries"
        case chartValueAxis = "chartValueAxis"
        case genericChartLabelFormatting = "genericChartLabelFormatting"
    }

    public init(chartCategoryAxis: ChartCategoryAxisSchema?, presetIdentifier: String?, typeIdentifier: ChartLabelFormattingSchemaTypeIdentifier?, version: String?, chartSeries: ChartSeriesSchema?, chartValueAxis: ChartValueAxisSchema?, genericChartLabelFormatting: GenericChartLabelFormattingSchema?) {
        self.chartCategoryAxis = chartCategoryAxis
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.chartSeries = chartSeries
        self.chartValueAxis = chartValueAxis
        self.genericChartLabelFormatting = genericChartLabelFormatting
    }
}

// MARK: ChartLabelFormattingSchema convenience initializers and mutators

public extension ChartLabelFormattingSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartLabelFormattingSchema.self, from: data)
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
        chartCategoryAxis: ChartCategoryAxisSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartLabelFormattingSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        chartSeries: ChartSeriesSchema?? = nil,
        chartValueAxis: ChartValueAxisSchema?? = nil,
        genericChartLabelFormatting: GenericChartLabelFormattingSchema?? = nil
    ) -> ChartLabelFormattingSchema {
        return ChartLabelFormattingSchema(
            chartCategoryAxis: chartCategoryAxis ?? self.chartCategoryAxis,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            chartSeries: chartSeries ?? self.chartSeries,
            chartValueAxis: chartValueAxis ?? self.chartValueAxis,
            genericChartLabelFormatting: genericChartLabelFormatting ?? self.genericChartLabelFormatting
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
