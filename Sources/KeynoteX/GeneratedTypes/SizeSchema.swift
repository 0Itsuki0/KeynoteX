import Foundation

/// If present, the size of the rectangle that `start_point` and `end_point` are relative to.
/// When filling an area, the gradient's start and end points are transformed so that this
/// size covers the filled area. For details, see `start_point`.
///
/// A width and height in whichever coordinate space the property using it defines.
///
/// A size is always unrotated; `Geometry` covers how an object's size relates to its
/// rotation and its position.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Size for full
/// documentation.
///
/// The size of the rectangle that `start_point` and `end_point` are relative to. When
/// filling an area, the gradient's start and end points are transformed so that this size
/// covers the filled area.
///
/// The width and height of the object's bounding box, in points, before rotation and
/// flipping are applied. The width or height may be zero for objects without an intrinsic
/// size, such as audio.
///
/// If present, `path` is treated as relative to a rectangle at the origin with this size,
/// and then stretched to cover the natural size of the image. If absent, it's assumed to
/// equal the natural size of the image.
///
/// The width and height of the rectangle.
///
/// The size of every slide in the presentation, in points. If it's absent, a reader must
/// supply the size, for example, from the theme, or reject the document.
// MARK: - SizeSchema
public struct SizeSchema: Codable, Hashable, Equatable, Sendable {
    /// The height, in points.
    public var height: Double
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: SizeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The width, in points.
    public var width: Double

    public enum CodingKeys: String, CodingKey {
        case height = "height"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case width = "width"
    }

    public init(height: Double, presetIdentifier: String?, typeIdentifier: SizeSchemaTypeIdentifier?, version: String?, width: Double) {
        self.height = height
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.width = width
    }
}

// MARK: SizeSchema convenience initializers and mutators

public extension SizeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SizeSchema.self, from: data)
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
        height: Double? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: SizeSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        width: Double? = nil
    ) -> SizeSchema {
        return SizeSchema(
            height: height ?? self.height,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            width: width ?? self.width
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
