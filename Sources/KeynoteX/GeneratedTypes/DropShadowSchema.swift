import Foundation

/// A shadow whose silhouette appears as though cast by a light source facing down toward the
/// plane of the object.
///
/// The silhouette is blurred by `radius` and displaced `offset` points in the direction
/// given by `angle`. It's the simplest of the three shadow kinds.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/DropShadow for full
/// documentation.
// MARK: - DropShadowSchema
public struct DropShadowSchema: Codable, Hashable, Equatable, Sendable {
    /// The angle at which the shadow is offset from its default position, directly below the
    /// object. It's in degrees, in the range `0` to `360`, measured counterclockwise with `0`
    /// corresponding to horizontal left-to-right. Validation: minimum value `0`, maximum value
    /// `360`.
    public var angle: Double?
    /// The color of the cast shadow. If absent, the shadow is black.
    @Indirect public var color: ColorSchema?
    /// The distance, in points, by which the shadow is offset from its default position, in the
    /// direction of `angle`, in the range `0` to `50`. Validation: minimum value `0`, maximum
    /// value `50`.
    public var offset: Double?
    /// The opacity of the cast shadow, in the range `0` to `1`. Validation: minimum value `0`,
    /// maximum value `1`.
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The radius (size) of the cast shadow's blur, in the range `0` to `100`. Validation:
    /// minimum value `0`, maximum value `100`.
    public var radius: Double?
    public let typeIdentifier: DropShadowSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case angle = "angle"
        case color = "color"
        case offset = "offset"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case radius = "radius"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(angle: Double?, color: ColorSchema?, offset: Double?, opacity: Double?, presetIdentifier: String?, radius: Double?, typeIdentifier: DropShadowSchemaTypeIdentifier?, version: String?) {
        self.angle = angle
        self.color = color
        self.offset = offset
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.radius = radius
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: DropShadowSchema convenience initializers and mutators

public extension DropShadowSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(DropShadowSchema.self, from: data)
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
        color: ColorSchema?? = nil,
        offset: Double?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        radius: Double?? = nil,
        typeIdentifier: DropShadowSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> DropShadowSchema {
        return DropShadowSchema(
            angle: angle ?? self.angle,
            color: color ?? self.color,
            offset: offset ?? self.offset,
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            radius: radius ?? self.radius,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
