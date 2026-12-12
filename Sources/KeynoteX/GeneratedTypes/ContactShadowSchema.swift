import Foundation

/// A shadow whose silhouette pools under the object's bottom edge as though the object were
/// standing on a ground plane.
///
/// The shadow is anchored to that edge, and `height` controls how far it's foreshortened.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ContactShadow for full
/// documentation.
// MARK: - ContactShadowSchema
public struct ContactShadowSchema: Codable, Hashable, Equatable, Sendable {
    /// The color of the cast shadow. If absent, the shadow is black.
    @Indirect public var color: ColorSchema?
    /// The apparent height of the cast shadow, given as the sine of the viewing angle between
    /// the imaginary ground plane and the eye, in the range sin(5°) to sin(35°); it controls how
    /// much the contact shadow is foreshortened. The default is sin(10°). Validation: minimum
    /// value `0.08715574`, maximum value `0.57357644`.
    public var height: Double?
    /// The vertical distance, in points, between the bottom edge of the object and the point at
    /// which the imaginary ground plane is positioned. Positive values move the shadow farther
    /// down, and negative values move it up behind the object. Validation: minimum value `-75`,
    /// maximum value `75`.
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
    /// The radius (size) of the cast shadow's blur, in the range `10` to `100`. Validation:
    /// minimum value `10`, maximum value `100`.
    public var radius: Double?
    public var typeIdentifier: ContactShadowSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case color = "color"
        case height = "height"
        case offset = "offset"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case radius = "radius"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(color: ColorSchema?, height: Double?, offset: Double?, opacity: Double?, presetIdentifier: String?, radius: Double?, typeIdentifier: ContactShadowSchemaTypeIdentifier?, version: String?) {
        self.color = color
        self.height = height
        self.offset = offset
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.radius = radius
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ContactShadowSchema convenience initializers and mutators

public extension ContactShadowSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ContactShadowSchema.self, from: data)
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
        height: Double?? = nil,
        offset: Double?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        radius: Double?? = nil,
        typeIdentifier: ContactShadowSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ContactShadowSchema {
        return ContactShadowSchema(
            color: color ?? self.color,
            height: height ?? self.height,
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
