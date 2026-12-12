import Foundation

/// The kind of bullet or number shown at this level.
///
/// The kind of label shown at a list level.
///
/// The `string` and `image` cases carry the label's content, size, and offset; `number`
/// carries a numbering format and size; and `none` and `null_image` carry no value.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListLabelType for full
/// documentation.
public enum ListLabelTypeSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(ListLabelTypeSchemaEnum)
    case listLabelTypeSchemaClass(ListLabelTypeSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ListLabelTypeSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ListLabelTypeSchemaClass.self) {
            self = .listLabelTypeSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ListLabelTypeSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ListLabelTypeSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .listLabelTypeSchemaClass(let x):
            try container.encode(x)
        }
    }
}
