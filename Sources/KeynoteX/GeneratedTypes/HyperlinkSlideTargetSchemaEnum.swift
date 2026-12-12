import Foundation

/// The first slide in the presentation.
///
/// The last slide in the presentation.
///
/// The slide most recently viewed before the slide.
///
/// The slide immediately after the slide containing the link.
///
/// The slide immediately before the slide containing the link.
public enum HyperlinkSlideTargetSchemaEnum: String, Codable, Hashable, Equatable, Sendable {
    case first = "first"
    case last = "last"
    case lastViewed = "last_viewed"
    case next = "next"
    case previous = "previous"
}
