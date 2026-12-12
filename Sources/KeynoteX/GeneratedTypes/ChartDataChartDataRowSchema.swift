import Foundation

/// One row of the chart's data grid, holding its cells in column order.
///
/// A row isn't necessarily a series: `plot_direction` decides whether rows or columns become
/// the chart's series. Rows need not be the same length, because the grid is padded out to
/// its longest row.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartData.ChartDataRow
/// for full documentation.
// MARK: - ChartDataChartDataRowSchema
public struct ChartDataChartDataRowSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ChartDataChartDataRowSchemaTypeIdentifier?
    /// The row's cells, in column order. Rows need not be the same length: a short row is padded
    /// with empty cells to the length of the longest row.
    public var values: [ChartDataChartDataValueSchema]
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case values = "values"
        case version = "version"
    }

    public init(presetIdentifier: String?, typeIdentifier: ChartDataChartDataRowSchemaTypeIdentifier?, values: [ChartDataChartDataValueSchema], version: String?) {
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.values = values
        self.version = version
    }
}

// MARK: ChartDataChartDataRowSchema convenience initializers and mutators

public extension ChartDataChartDataRowSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartDataChartDataRowSchema.self, from: data)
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
        typeIdentifier: ChartDataChartDataRowSchemaTypeIdentifier?? = nil,
        values: [ChartDataChartDataValueSchema]? = nil,
        version: String?? = nil
    ) -> ChartDataChartDataRowSchema {
        return ChartDataChartDataRowSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            values: values ?? self.values,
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
