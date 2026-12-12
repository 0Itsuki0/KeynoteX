import Foundation

/// The reflection shown for the connection line.
///
/// A mirrored copy of the object that the reader drew directly below it on a ground plane
/// aligned to the horizontal axis, fading out with distance.
///
/// It extends down 40% of the object's height, at most 120 points.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Reflection for full
/// documentation.
///
/// The reflection shown for the image.
///
/// The reflection shown for the movie.
///
/// The reflection for the shape.
///
/// The reflection shown for the text box.
///
/// The reflection of the image or movie.
///
/// The reflection of the shape.
// MARK: - ReflectionSchema
public struct ReflectionSchema: Codable, Hashable, Equatable, Sendable {
    /// An exponent, `1` or greater, that sets how quickly the reflection fades from `opacity` to
    /// clear. A value of `1` fades linearly to 40% of the object's height (at most 120 points)
    /// when measured from the apparent ground plane, and larger values fade out more quickly.
    /// Validation: minimum value `1`.
    public var fadeAcceleration: Double?
    /// The reflection's opacity where it meets the object, in the range `0` to `1` (`0` is
    /// invisible). The reflection fades away from this opacity to zero as it extends farther
    /// down, at a rate set by `fade_acceleration`. Validation: minimum value `0`, maximum value
    /// `1`.
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ReflectionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case fadeAcceleration = "fade_acceleration"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(fadeAcceleration: Double?, opacity: Double?, presetIdentifier: String?, typeIdentifier: ReflectionSchemaTypeIdentifier?, version: String?) {
        self.fadeAcceleration = fadeAcceleration
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ReflectionSchema convenience initializers and mutators

public extension ReflectionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ReflectionSchema.self, from: data)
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
        fadeAcceleration: Double?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ReflectionSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ReflectionSchema {
        return ReflectionSchema(
            fadeAcceleration: fadeAcceleration ?? self.fadeAcceleration,
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
