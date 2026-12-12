import Foundation

/// A stroke drawn along a path, such as a border around an object.
///
/// The stroke is a line or a picture frame, or `empty` for no stroke or border.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stroke for full
/// documentation.
///
/// The stroke of the series' line, or of the border of its bars, columns, or wedges. Bubble
/// series have no such stroke (see `symbol_stroke` instead): a stroke supplied for one is
/// ignored and isn't preserved.
///
/// The stroke of the data symbols drawn at each data point. It applies only to series that
/// draw data symbols, which for this purpose include bubbles.
///
/// The stroke used to draw the connection line.
///
/// A border stroke drawn around the image. Defaults to no border.
///
/// The border stroke drawn around the movie. The default is no border.
///
/// The stroke that appears along the shape's path.
///
/// The stroke along the bottom edge of the cell.
///
/// The stroke along the left edge of the cell.
///
/// The stroke along the right edge of the cell.
///
/// The stroke along the top edge of the cell.
///
/// The outer top and bottom borders of the body region.
///
/// The horizontal gridlines between body rows (interior only; the outer borders are
/// `horizontal_border_stroke`).
///
/// The outer left and right borders of the body region.
///
/// The vertical gridlines between body columns (interior only; the outer borders are
/// `vertical_border_stroke`).
///
/// The outer border around the region.
///
/// The horizontal gridlines between cells inside the region.
///
/// The stroke that separates this region from the adjacent body.
///
/// The vertical gridlines between cells inside the region.
///
/// The stroke applied to the outer border edges this preset turns on.
///
/// The stroke applied to the interior horizontal gridlines this preset turns on.
///
/// The stroke applied to the interior vertical gridlines this preset turns on.
///
/// The border around the text box's shape.
///
/// The stroke or border drawn around an image or movie.
///
/// The stroke or border drawn around the shape or, for a line or connection line, the stroke
/// drawn along the line itself.
public enum StrokeSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(ESchema)
    case strokeSchemaClass(StrokeSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ESchema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(StrokeSchemaClass.self) {
            self = .strokeSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(StrokeSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for StrokeSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .strokeSchemaClass(let x):
            try container.encode(x)
        }
    }
}
