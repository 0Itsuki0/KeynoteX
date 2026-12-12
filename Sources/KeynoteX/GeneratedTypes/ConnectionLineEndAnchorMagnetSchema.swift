import Foundation

/// Which point on the connected object this end attaches to.
///
/// The point on the anchored object that the line connects to.
///
/// Keynote connects every line the same way, whatever this value is: aimed at the object's
/// center and stopped at its outline.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ConnectionLine.End.Anchor.Magnet
/// for full documentation.
public enum ConnectionLineEndAnchorMagnetSchema: Codable, Hashable, Equatable, Sendable {
    case connectionLineEndAnchorMagnetSchemaClass(ConnectionLineEndAnchorMagnetSchemaClass)
    case enumeration(ConnectionLineEndAnchorMagnetSchemaEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ConnectionLineEndAnchorMagnetSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ConnectionLineEndAnchorMagnetSchemaClass.self) {
            self = .connectionLineEndAnchorMagnetSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ConnectionLineEndAnchorMagnetSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ConnectionLineEndAnchorMagnetSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .connectionLineEndAnchorMagnetSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
