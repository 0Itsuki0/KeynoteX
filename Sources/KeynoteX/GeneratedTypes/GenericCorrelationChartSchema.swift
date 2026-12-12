import Foundation

/// An object with only the properties of CorrelationChart.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `CorrelationChart`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `CorrelationChart`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericCorrelationChart
/// for full documentation.
// MARK: - GenericCorrelationChartSchema
public struct GenericCorrelationChartSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: GenericCorrelationChartSchemaTypeIdentifier?
    /// The horizontal (X) value axis. When omitted, the X axis keeps the appearance it inherits
    /// from the chart's style.
    @Indirect public var valueAxisX: ChartValueAxisSchema?
    /// The vertical (Y) value axis. When omitted, the Y axis keeps the appearance it inherits
    /// from the chart's style.
    @Indirect public var valueAxisY: ChartValueAxisSchema?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case valueAxisX = "value_axis_x"
        case valueAxisY = "value_axis_y"
        case version = "version"
    }

    public init(presetIdentifier: String?, typeIdentifier: GenericCorrelationChartSchemaTypeIdentifier?, valueAxisX: ChartValueAxisSchema?, valueAxisY: ChartValueAxisSchema?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.valueAxisX = valueAxisX
        self.valueAxisY = valueAxisY
        self.version = version
    }
}

// MARK: GenericCorrelationChartSchema convenience initializers and mutators

public extension GenericCorrelationChartSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericCorrelationChartSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        typeIdentifier: GenericCorrelationChartSchemaTypeIdentifier?? = nil,
        valueAxisX: ChartValueAxisSchema?? = nil,
        valueAxisY: ChartValueAxisSchema?? = nil,
        version: String?? = nil
    ) -> GenericCorrelationChartSchema {
        return GenericCorrelationChartSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            valueAxisX: valueAxisX ?? self.valueAxisX,
            valueAxisY: valueAxisY ?? self.valueAxisY,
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
