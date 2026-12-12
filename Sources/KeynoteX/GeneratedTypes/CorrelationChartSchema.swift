import Foundation

/// The axes shared by every chart type that plots one value scale against another.
///
/// These chart types are the scatter and bubble charts and their interactive variants. They
/// have an X and a Y value axis and no category axis.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/CorrelationChart for
/// full documentation.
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
/// An object with only the properties of CorrelationChart.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `CorrelationChart`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `CorrelationChart`.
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
// MARK: - CorrelationChartSchema
public struct CorrelationChartSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var bubbleChart: BubbleChartSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: CorrelationChartSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var bubbleInteractiveChart: BubbleInteractiveChartSchema?
    @Indirect public var genericCorrelationChart: GenericCorrelationChartSchema?
    @Indirect public var scatterChart: ScatterChartSchema?
    @Indirect public var scatterInteractiveChart: ScatterInteractiveChartSchema?

    public enum CodingKeys: String, CodingKey {
        case bubbleChart = "bubbleChart"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case bubbleInteractiveChart = "bubbleInteractiveChart"
        case genericCorrelationChart = "genericCorrelationChart"
        case scatterChart = "scatterChart"
        case scatterInteractiveChart = "scatterInteractiveChart"
    }

    public init(bubbleChart: BubbleChartSchema?, presetIdentifier: String?, typeIdentifier: CorrelationChartSchemaTypeIdentifier?, version: String?, bubbleInteractiveChart: BubbleInteractiveChartSchema?, genericCorrelationChart: GenericCorrelationChartSchema?, scatterChart: ScatterChartSchema?, scatterInteractiveChart: ScatterInteractiveChartSchema?) {
        self.bubbleChart = bubbleChart
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.bubbleInteractiveChart = bubbleInteractiveChart
        self.genericCorrelationChart = genericCorrelationChart
        self.scatterChart = scatterChart
        self.scatterInteractiveChart = scatterInteractiveChart
    }
}

// MARK: CorrelationChartSchema convenience initializers and mutators

public extension CorrelationChartSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CorrelationChartSchema.self, from: data)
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
        bubbleChart: BubbleChartSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: CorrelationChartSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        bubbleInteractiveChart: BubbleInteractiveChartSchema?? = nil,
        genericCorrelationChart: GenericCorrelationChartSchema?? = nil,
        scatterChart: ScatterChartSchema?? = nil,
        scatterInteractiveChart: ScatterInteractiveChartSchema?? = nil
    ) -> CorrelationChartSchema {
        return CorrelationChartSchema(
            bubbleChart: bubbleChart ?? self.bubbleChart,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            bubbleInteractiveChart: bubbleInteractiveChart ?? self.bubbleInteractiveChart,
            genericCorrelationChart: genericCorrelationChart ?? self.genericCorrelationChart,
            scatterChart: scatterChart ?? self.scatterChart,
            scatterInteractiveChart: scatterInteractiveChart ?? self.scatterInteractiveChart
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
