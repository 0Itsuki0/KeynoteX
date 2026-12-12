import Foundation

/// A single value in the chart's data grid.
///
/// A value is a number, a date, or a duration; a cell holding anything else, text included,
/// is read as empty.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartData.ChartDataValue
/// for full documentation.
///
/// The upper bound of the axis, which must be above `min`. A date or duration bound takes
/// effect but isn't written back out, so only a numeric bound is kept when Keynote exports
/// the presentation. If it's omitted, the axis scales itself to the data.
///
/// The lower bound of the axis, which must be below `max`. A date or duration bound takes
/// effect but isn't written back out, so only a numeric bound is kept when Keynote exports
/// the presentation. If it's omitted, the axis scales itself to the data.
public enum ChartDataChartDataValueSchema: Codable, Hashable, Equatable, Sendable {
    case chartDataChartDataValueSchemaClass(ChartDataChartDataValueSchemaClass)
    case enumeration(ESchema)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ESchema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ChartDataChartDataValueSchemaClass.self) {
            self = .chartDataChartDataValueSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ChartDataChartDataValueSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ChartDataChartDataValueSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .chartDataChartDataValueSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
