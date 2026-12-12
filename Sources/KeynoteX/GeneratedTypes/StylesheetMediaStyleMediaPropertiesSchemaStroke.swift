import Foundation

public enum StylesheetMediaStyleMediaPropertiesSchemaStroke: Codable, Hashable, Equatable, Sendable {
    case enumeration(ESchema)
    case purpleStrokeSchema(PurpleStrokeSchema)
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ESchema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(PurpleStrokeSchema.self) {
            self = .purpleStrokeSchema(x)
            return
        }
        if container.decodeNil() {
            self = .null
            return
        }
        throw DecodingError.typeMismatch(StylesheetMediaStyleMediaPropertiesSchemaStroke.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for StylesheetMediaStyleMediaPropertiesSchemaStroke"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .purpleStrokeSchema(let x):
            try container.encode(x)
        case .null:
            try container.encodeNil()
        }
    }
}
