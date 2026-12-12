import Foundation

/// The number and spacing of the columns. The default is a single column of full width.
///
/// The arrangement of a text area into columns, and the width of the gutters between them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ColumnMetrics for full
/// documentation.
public enum ColumnMetricsSchema: Codable, Hashable, Equatable, Sendable {
    case columnMetricsSchemaClass(ColumnMetricsSchemaClass)
    case enumeration(ColumnMetricsSchemaEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ColumnMetricsSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ColumnMetricsSchemaClass.self) {
            self = .columnMetricsSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ColumnMetricsSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ColumnMetricsSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .columnMetricsSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
