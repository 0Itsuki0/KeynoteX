import Foundation

/// The routing style of the connection line.
///
/// How a connection line is routed between its ends.
///
/// A curved route whose control position lies almost on the line between the two ends is
/// written back as `straight`, and that position is discarded.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ConnectionLine.LineType
/// for full documentation.
public enum ConnectionLineLineTypeSchema: Codable, Hashable, Equatable, Sendable {
    case connectionLineLineTypeSchemaClass(ConnectionLineLineTypeSchemaClass)
    case enumeration(ConnectionLineLineTypeSchemaEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ConnectionLineLineTypeSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ConnectionLineLineTypeSchemaClass.self) {
            self = .connectionLineLineTypeSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ConnectionLineLineTypeSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ConnectionLineLineTypeSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .connectionLineLineTypeSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
