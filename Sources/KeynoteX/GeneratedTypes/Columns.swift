import Foundation

public enum Columns: Codable, Hashable, Equatable, Sendable {
    case columnsClass(ColumnsClass)
    case enumeration(ColumnMetricsSchemaEnum)
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ColumnMetricsSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ColumnsClass.self) {
            self = .columnsClass(x)
            return
        }
        if container.decodeNil() {
            self = .null
            return
        }
        throw DecodingError.typeMismatch(Columns.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Columns"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .columnsClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        case .null:
            try container.encodeNil()
        }
    }
}
