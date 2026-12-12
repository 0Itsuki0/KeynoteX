import Foundation

/// The fill inside the characters, which can be a color, a gradient, or an image. The
/// outline around the characters comes from `stroke` instead.
///
/// A style that fills an area with exactly one of a solid color, a gradient, or an image.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill for full
/// documentation.
///
/// The fill of the series' bars, columns, wedges, or area. `null` clears the fill; omitting
/// the key inherits it from the chart's style. It's ignored when `fill_reuse_rules` derives
/// the fill from another color instead.
///
/// The fill of the data symbols drawn at each data point. `null` clears the fill; omitting
/// the key inherits it from the chart's style. It applies only to series that draw data
/// symbols, which for this purpose include bubbles.
///
/// The fill of the shape's interior. If absent, it uses the the fill from the shape's preset
/// style.
///
/// The cell's background fill (color, gradient, or image). If it's absent, the fill is
/// inherited; an explicit `null` gives the cell no fill, which isn't the same as a fill at
/// 0% opacity.
///
/// The fill applied to alternating body rows when `has_alternating_rows` is `true`. If it's
/// absent, it's inherited; an explicit `null` leaves the alternating rows unfilled, which
/// isn't the same as a fill at 0% opacity.
///
/// The fill inside the text box. If absent, the fill from the text box's preset style is
/// used.
///
/// The fill used to decorate the interior of the shape. `null` clears the fill; if the key
/// is omitted, the fill is inherited, and with no fill to inherit, the shape is unfilled.
///
/// A solid color fill.
///
/// A gradient fill, either linear or radial.
///
/// An image fill, with optional scale and tint.
// MARK: - FillSchema
public struct FillSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var color: ColorSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: CharacterFillTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var gradient: FillGradientSchema?
    @Indirect public var image: FillImageFillSchema?

    public enum CodingKeys: String, CodingKey {
        case color = "color"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case gradient = "gradient"
        case image = "image"
    }

    public init(color: ColorSchema?, presetIdentifier: String?, typeIdentifier: CharacterFillTypeIdentifier?, version: String?, gradient: FillGradientSchema?, image: FillImageFillSchema?) {
        self.color = color
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.gradient = gradient
        self.image = image
    }
}

// MARK: FillSchema convenience initializers and mutators

public extension FillSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillSchema.self, from: data)
    }

    init(_ json: String, using encoding: String.Encoding = .utf8) throws {
        guard let data = json.data(using: encoding) else {
            throw NSError(domain: "JSONDecoding", code: 0, userInfo: nil)
        }
        try self.init(data: data)
    }

    init(fromURL url: URL) throws {
        try self.init(data: try Data(contentsOf: url))
    }

    func with(
        color: ColorSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: CharacterFillTypeIdentifier?? = nil,
        version: String?? = nil,
        gradient: FillGradientSchema?? = nil,
        image: FillImageFillSchema?? = nil
    ) -> FillSchema {
        return FillSchema(
            color: color ?? self.color,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            gradient: gradient ?? self.gradient,
            image: image ?? self.image
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
