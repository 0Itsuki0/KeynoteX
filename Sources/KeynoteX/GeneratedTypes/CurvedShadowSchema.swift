import Foundation

/// A shadow whose silhouette curls away from the object, as if it were a page lifting off
/// the surface rather than lying flat.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/CurvedShadow for full
/// documentation.
// MARK: - CurvedShadowSchema
public struct CurvedShadowSchema: Codable, Hashable, Equatable, Sendable {
    /// The angle at which the shadow is offset from its default position, directly below the
    /// object. It's in degrees, in the range `0` to `360`, measured counterclockwise with `0`
    /// corresponding to horizontal left-to-right. Validation: minimum value `0`, maximum value
    /// `360`.
    public var angle: Double?
    /// The color of the cast shadow. If absent, the shadow is black.
    @Indirect public var color: ColorSchema?
    /// The amount by which the shadow curls away from the object, in the range `-1` to `1`. When
    /// `curve` is `0`, the shadow is cast as though the object were lying flat. Negative values
    /// of `curve` make the cast shadow appear as though the object were concave, with the left
    /// and right edges bulging toward the viewer; positive values make the cast shadow appear as
    /// though the object were convex, with the vertical center axis bulging toward the viewer.
    /// Validation: minimum value `-1`, maximum value `1`.
    public var curve: Double?
    /// The amount by which the shadow is offset from its default position, in the direction of
    /// `angle`, in the range `-50` to `50`. Validation: minimum value `-50`, maximum value `50`.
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
    public var typeIdentifier: CurvedShadowSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case angle = "angle"
        case color = "color"
        case curve = "curve"
        case offset = "offset"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case radius = "radius"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(angle: Double?, color: ColorSchema?, curve: Double?, offset: Double?, opacity: Double?, presetIdentifier: String?, radius: Double?, typeIdentifier: CurvedShadowSchemaTypeIdentifier?, version: String?) {
        self.angle = angle
        self.color = color
        self.curve = curve
        self.offset = offset
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.radius = radius
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: CurvedShadowSchema convenience initializers and mutators

public extension CurvedShadowSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CurvedShadowSchema.self, from: data)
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
        curve: Double?? = nil,
        offset: Double?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        radius: Double?? = nil,
        typeIdentifier: CurvedShadowSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> CurvedShadowSchema {
        return CurvedShadowSchema(
            angle: angle ?? self.angle,
            color: color ?? self.color,
            curve: curve ?? self.curve,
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
