import Foundation

/// The object's center. It's the only value Keynote writes.
///
/// Not used.
public enum ConnectionLineEndAnchorMagnetSchemaEnum: String, Codable, Hashable, Equatable, Sendable {
    case center = "center"
    case east = "east"
    case north = "north"
    case south = "south"
    case west = "west"
}
