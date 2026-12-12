import Foundation

/// Labels drawn horizontally, with no rotation.
///
/// Labels rotated diagonally, at 45 degrees.
///
/// Labels rotated to vertical, at 90 degrees.
///
/// Radar charts only: labels drawn along the spoke they label.
///
/// Radar charts only: labels drawn at right angles to the spoke they label.
///
/// Labels rotated diagonally the opposite way from `left_diagonal`, at 315 degrees
/// (equivalently -45 degrees).
///
/// Labels rotated to vertical the opposite way from `left_vertical`, at 270 degrees
/// (equivalently -90 degrees).
public enum ChartAxisCommonAxisLabelOrientationSchemaEnum: String, Codable, Hashable, Equatable, Sendable {
    case horizontal = "horizontal"
    case leftDiagonal = "left_diagonal"
    case leftVertical = "left_vertical"
    case parallel = "parallel"
    case perpendicular = "perpendicular"
    case rightDiagonal = "right_diagonal"
    case rightVertical = "right_vertical"
}
