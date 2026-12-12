import Foundation

public enum ParagraphPropertiesBorderStyleTypeSchemaStroke: Codable, Hashable, Equatable, Sendable {
    case enumeration(Schema)
    case textStrokeSchemaClass(TextStrokeSchemaClass)
    case null

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(Schema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(TextStrokeSchemaClass.self) {
            self = .textStrokeSchemaClass(x)
            return
        }
        if container.decodeNil() {
            self = .null
            return
        }
        throw DecodingError.typeMismatch(ParagraphPropertiesBorderStyleTypeSchemaStroke.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ParagraphPropertiesBorderStyleTypeSchemaStroke"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .textStrokeSchemaClass(let x):
            try container.encode(x)
        case .null:
            try container.encodeNil()
        }
    }
}
