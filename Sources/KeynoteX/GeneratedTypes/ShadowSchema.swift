import Foundation

/// The shadow applied to the characters.
///
/// The kind of shadow cast by an object, or `none` for no shadow.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Shadow for full
/// documentation.
///
/// The shadow shown beneath the connection line.
///
/// The shadow shown beneath the image.
///
/// The shadow shown beneath the movie.
///
/// The shadow beneath the shape.
///
/// The shadow shown beneath the text box.
///
/// The shadow applied to the list label or number.
///
/// The shadow cast behind the image or movie.
///
/// The shadow cast behind the shape.
public enum ShadowSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(Schema)
    case shadowSchemaClass(ShadowSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(Schema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ShadowSchemaClass.self) {
            self = .shadowSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ShadowSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ShadowSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .shadowSchemaClass(let x):
            try container.encode(x)
        }
    }
}
