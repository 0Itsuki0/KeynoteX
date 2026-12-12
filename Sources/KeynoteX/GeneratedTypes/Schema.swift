import Foundation

/// No stroke.
///
/// No shadow. This case is accepted when reading but isn't written; the shadow property is
/// omitted instead.
public enum Schema: String, Codable, Hashable, Equatable, Sendable {
    case none = "none"
}
