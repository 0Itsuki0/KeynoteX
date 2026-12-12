import Foundation

/// An object with only the properties of CategoryComparisonChart.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `CategoryComparisonChart`, though, so this
/// object never appears in a document; its properties appear only as part of the types that
/// adopt `CategoryComparisonChart`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericCategoryComparisonChart
/// for full documentation.
// MARK: - GenericCategoryComparisonChartSchema
public struct GenericCategoryComparisonChartSchema: Codable, Hashable, Equatable, Sendable {
    /// The category axis, along which Keynote lays out the chart's categories. When omitted, the
    /// category axis keeps the appearance it inherits from the chart's style.
    @Indirect public var categoryAxis: ChartCategoryAxisSchema?
    /// The identifier of the preset that this value adopts.
    ///
    /// A property that's absent here uses that preset, then its parent chain, and a property
    /// that's present here takes precedence. An identifier that matches no preset isn't an
    /// error: the properties it might supply fall back to their declared defaults. Declare
    /// presets in `presets.json`; a few types look first in the document's stylesheet, and their
    /// descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: GenericCategoryComparisonChartSchemaTypeIdentifier?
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
        case categoryAxis = "category_axis"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case valueAxis = "value_axis"
        case valueAxisSecondary = "value_axis_secondary"
        case version = "version"
    }

    public init(categoryAxis: ChartCategoryAxisSchema?, presetIdentifier: String?, typeIdentifier: GenericCategoryComparisonChartSchemaTypeIdentifier?, valueAxis: ChartValueAxisSchema?, valueAxisSecondary: ChartValueAxisSchema?, version: String?) {
        self.categoryAxis = categoryAxis
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.valueAxis = valueAxis
        self.valueAxisSecondary = valueAxisSecondary
        self.version = version
    }
}

// MARK: GenericCategoryComparisonChartSchema convenience initializers and mutators

public extension GenericCategoryComparisonChartSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericCategoryComparisonChartSchema.self, from: data)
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
        categoryAxis: ChartCategoryAxisSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: GenericCategoryComparisonChartSchemaTypeIdentifier?? = nil,
        valueAxis: ChartValueAxisSchema?? = nil,
        valueAxisSecondary: ChartValueAxisSchema?? = nil,
        version: String?? = nil
    ) -> GenericCategoryComparisonChartSchema {
        return GenericCategoryComparisonChartSchema(
            categoryAxis: categoryAxis ?? self.categoryAxis,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
