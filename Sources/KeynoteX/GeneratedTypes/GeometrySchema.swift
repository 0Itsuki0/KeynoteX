import Foundation

/// The object's position and size. If this value is absent, Keynote places the object
/// automatically, with a default position and size for its kind.
///
/// The bounding box in which an object is positioned.
///
/// `position` and `size` are in points. `position` is measured after rotation and `size`
/// before it, so the object's center is the center of the rotated bounding box whose
/// top-left corner is `position`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Geometry for full
/// documentation.
///
/// The legend's position and size. `Geometry.position` is the offset from the center of the
/// chart's plot area to the legend's top-left corner, so either coordinate can be negative,
/// and `Geometry.size` is its width and height. `Geometry.angle`,
/// `Geometry.flip_horizontally`, `Geometry.width_valid`, and `Geometry.height_valid` don't
/// apply to a legend and aren't preserved.
///
/// The geometry of the frame used to crop the image's resource, in the same coordinate space
/// as the image's own `geometry`. Either this or `path` must be present.
// MARK: - GeometrySchema
public struct GeometrySchema: Codable, Hashable, Equatable, Sendable {
    /// The rotation of the object's bounding box around its center, in degrees measured
    /// counterclockwise. It's written in the range `0` to `360` (exclusive); values outside that
    /// range are mapped to the equivalent angle within it.
    public var angle: Double?
    /// Whether the object is mirrored across the vertical axis through its center, before
    /// rotation by `angle` is applied. A vertical flip is represented by combining a horizontal
    /// flip with a 180-degree rotation.
    public var flipHorizontally: Bool?
    /// Whether the object's height is valid. When `false` for an object that can compute its own
    /// height, the natural height that fits its text is used instead of the height in `size`.
    public var heightValid: Bool?
    /// The top-left corner of the object's axis-aligned bounding box, measured after rotation is
    /// applied. Coordinates are absolute within the containing slide, even for an object nested
    /// inside a group.
    @Indirect public var position: PositionSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The width and height of the object's bounding box, in points, before rotation and
    /// flipping are applied. The width or height may be zero for objects without an intrinsic
    /// size, such as audio.
    @Indirect public var size: SizeSchema
    public let typeIdentifier: GeometrySchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// Whether the object's width is valid. When `false` for an object that can compute its own
    /// width, the natural width that fits its text is used instead of the width in `size`.
    public var widthValid: Bool?

    public enum CodingKeys: String, CodingKey {
        case angle = "angle"
        case flipHorizontally = "flip_horizontally"
        case heightValid = "height_valid"
        case position = "position"
        case presetIdentifier = "preset_identifier"
        case size = "size"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case widthValid = "width_valid"
    }

    public init(angle: Double?, flipHorizontally: Bool?, heightValid: Bool?, position: PositionSchema, presetIdentifier: String?, size: SizeSchema, typeIdentifier: GeometrySchemaTypeIdentifier?, version: String?, widthValid: Bool?) {
        self.angle = angle
        self.flipHorizontally = flipHorizontally
        self.heightValid = heightValid
        self.position = position
        self.presetIdentifier = presetIdentifier
        self.size = size
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.widthValid = widthValid
    }
}

// MARK: GeometrySchema convenience initializers and mutators

public extension GeometrySchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GeometrySchema.self, from: data)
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
        angle: Double?? = nil,
        flipHorizontally: Bool?? = nil,
        heightValid: Bool?? = nil,
        position: PositionSchema? = nil,
        presetIdentifier: String?? = nil,
        size: SizeSchema? = nil,
        typeIdentifier: GeometrySchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        widthValid: Bool?? = nil
    ) -> GeometrySchema {
        return GeometrySchema(
            angle: angle ?? self.angle,
            flipHorizontally: flipHorizontally ?? self.flipHorizontally,
            heightValid: heightValid ?? self.heightValid,
            position: position ?? self.position,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            size: size ?? self.size,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            widthValid: widthValid ?? self.widthValid
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
