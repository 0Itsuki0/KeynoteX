import Foundation

public enum Shadow: Codable, Hashable, Equatable, Sendable {
    case enumeration(Schema)
    case shadowClass(ShadowClass)
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(Schema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ShadowClass.self) {
            self = .shadowClass(x)
            return
        }
        if container.decodeNil() {
            self = .null
            return
        }
        throw DecodingError.typeMismatch(Shadow.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for Shadow"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .shadowClass(let x):
            try container.encode(x)
        case .null:
            try container.encodeNil()
        }
    }
}
