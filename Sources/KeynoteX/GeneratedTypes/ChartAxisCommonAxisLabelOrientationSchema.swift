import Foundation

/// The rotation of the axis's labels. The five straight-axis orientations correspond to
/// rotations of 0, 45, 90, 270, and 315 degrees, `custom` carries any other rotation, and
/// `parallel` and `perpendicular` apply to radar charts.
///
/// The orientation of an axis's labels relative to the axis.
///
/// Rotating the labels lets long labels stay legible without widening the chart.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartAxisCommon.AxisLabelOrientation
/// for full documentation.
public enum ChartAxisCommonAxisLabelOrientationSchema: Codable, Hashable, Equatable, Sendable {
    case chartAxisCommonAxisLabelOrientationSchemaClass(ChartAxisCommonAxisLabelOrientationSchemaClass)
    case enumeration(ChartAxisCommonAxisLabelOrientationSchemaEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ChartAxisCommonAxisLabelOrientationSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ChartAxisCommonAxisLabelOrientationSchemaClass.self) {
            self = .chartAxisCommonAxisLabelOrientationSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ChartAxisCommonAxisLabelOrientationSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ChartAxisCommonAxisLabelOrientationSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .chartAxisCommonAxisLabelOrientationSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
