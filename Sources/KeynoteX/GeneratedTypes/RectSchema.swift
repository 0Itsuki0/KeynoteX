import Foundation

/// If present, `path` is treated as relative to this rectangle, and then stretched
/// proportionally to cover the bounding box of the owner's geometry (`Image.Mask.geometry`
/// for an image mask) before the owner's flip and rotation apply. The owner's size and
/// position then become the bounds of the mapped path, so when `space` differs from the
/// path's tight bounds, the owner's written size and position aren't preserved, unless the
/// owner sizes itself to fit its text. When absent, the path's tight bounds are used. When
/// the owner has no geometry, `space` must equal those bounds, and the points are then
/// absolute coordinates in the containing slide.
///
/// An axis-aligned rectangle in whichever coordinate space the property using it defines.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Rect for full
/// documentation.
// MARK: - RectSchema
public struct RectSchema: Codable, Hashable, Equatable, Sendable {
    /// The top-left corner of the rectangle.
    @Indirect public var position: PositionSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The width and height of the rectangle.
    @Indirect public var size: SizeSchema
    public let typeIdentifier: RectSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case position = "position"
        case presetIdentifier = "preset_identifier"
        case size = "size"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(position: PositionSchema, presetIdentifier: String?, size: SizeSchema, typeIdentifier: RectSchemaTypeIdentifier?, version: String?) {
        self.position = position
        self.presetIdentifier = presetIdentifier
        self.size = size
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: RectSchema convenience initializers and mutators

public extension RectSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(RectSchema.self, from: data)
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
        position: PositionSchema? = nil,
        presetIdentifier: String?? = nil,
        size: SizeSchema? = nil,
        typeIdentifier: RectSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> RectSchema {
        return RectSchema(
            position: position ?? self.position,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            size: size ?? self.size,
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
