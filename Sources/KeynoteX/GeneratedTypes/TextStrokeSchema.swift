import Foundation

/// The stroke used to draw the border or rule.
///
/// A stroke for text, or a special value for no stroke.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/TextStroke for full
/// documentation.
///
/// The stroke that outlines the characters.
public enum TextStrokeSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(Schema)
    case textStrokeSchemaClass(TextStrokeSchemaClass)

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
        throw DecodingError.typeMismatch(TextStrokeSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for TextStrokeSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .textStrokeSchemaClass(let x):
            try container.encode(x)
        }
    }
}
