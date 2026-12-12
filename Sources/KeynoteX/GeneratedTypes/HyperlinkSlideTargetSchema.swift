import Foundation

/// A target slide inside the same presentation, given either by identifier or by position.
///
/// The five position cases have no settings of their own, can be written as a plain string,
/// and are the dependable choice when authoring, because they are resolved at the moment the
/// link is followed. `by_identifier` is meaningful only against identifiers belonging to the
/// document being read.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Hyperlink.SlideTarget
/// for full documentation.
public enum HyperlinkSlideTargetSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(HyperlinkSlideTargetSchemaEnum)
    case hyperlinkSlideTargetSchemaClass(HyperlinkSlideTargetSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(HyperlinkSlideTargetSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(HyperlinkSlideTargetSchemaClass.self) {
            self = .hyperlinkSlideTargetSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(HyperlinkSlideTargetSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for HyperlinkSlideTargetSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .hyperlinkSlideTargetSchemaClass(let x):
            try container.encode(x)
        }
    }
}
