import Foundation

/// No bullet or label for this level.
///
/// An image label whose image is missing. Nothing is drawn for the level, which still counts
/// as labeled rather than as `none`.
public enum ListLabelTypeSchemaEnum: String, Codable, Hashable, Equatable, Sendable {
    case none = "none"
    case nullImage = "null_image"
}
