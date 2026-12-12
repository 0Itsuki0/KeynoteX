import Foundation

/// No stroke or border.
///
/// An empty cell. Any cell that doesn't hold a number, a date, or a duration is written as
/// `empty`.
public enum ESchema: String, Codable, Hashable, Equatable, Sendable {
    case empty = "empty"
}
