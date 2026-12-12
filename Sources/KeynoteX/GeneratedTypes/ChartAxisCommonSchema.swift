import Foundation

/// The properties every chart axis shares, flattened into both the category axis and the
/// value axis.
///
/// They cover the axis's title, its tick labels and their rotation, and its tick marks. What
/// differs by kind of axis is on `ChartCategoryAxis` and `ChartValueAxis` themselves: the
/// axis line and its gridlines, a category axis's label spacing, and a value axis's scale
/// and bounds.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartAxisCommon for
/// full documentation.
///
/// The axis along which a chart's categories are laid out, on the chart types that have
/// one.
///
/// Pie, donut, scatter, and bubble charts have no category axis. A category axis describes
/// only its own appearance; the category names themselves come from the data grid's row or
/// column labels, whichever `ChartData.plot_direction` leaves as the category direction.
///
/// A numeric axis that a chart's values are measured against.
///
/// The same type serves every value axis a chart has, so a property takes effect only where
/// that axis supports it.
///
/// An object with only the properties of ChartAxisCommon.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `ChartAxisCommon`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `ChartAxisCommon`.
// MARK: - ChartAxisCommonSchema
public struct ChartAxisCommonSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var chartCategoryAxis: ChartCategoryAxisSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartAxisCommonSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var chartValueAxis: ChartValueAxisSchema?
    @Indirect public var genericChartAxisCommon: GenericChartAxisCommonSchema?

    public enum CodingKeys: String, CodingKey {
        case chartCategoryAxis = "chartCategoryAxis"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case chartValueAxis = "chartValueAxis"
        case genericChartAxisCommon = "genericChartAxisCommon"
    }

    public init(chartCategoryAxis: ChartCategoryAxisSchema?, presetIdentifier: String?, typeIdentifier: ChartAxisCommonSchemaTypeIdentifier?, version: String?, chartValueAxis: ChartValueAxisSchema?, genericChartAxisCommon: GenericChartAxisCommonSchema?) {
        self.chartCategoryAxis = chartCategoryAxis
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.chartValueAxis = chartValueAxis
        self.genericChartAxisCommon = genericChartAxisCommon
    }
}

// MARK: ChartAxisCommonSchema convenience initializers and mutators

public extension ChartAxisCommonSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartAxisCommonSchema.self, from: data)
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
        typeIdentifier: ChartAxisCommonSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        chartValueAxis: ChartValueAxisSchema?? = nil,
        genericChartAxisCommon: GenericChartAxisCommonSchema?? = nil
    ) -> ChartAxisCommonSchema {
        return ChartAxisCommonSchema(
            chartCategoryAxis: chartCategoryAxis ?? self.chartCategoryAxis,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            chartValueAxis: chartValueAxis ?? self.chartValueAxis,
            genericChartAxisCommon: genericChartAxisCommon ?? self.genericChartAxisCommon
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
