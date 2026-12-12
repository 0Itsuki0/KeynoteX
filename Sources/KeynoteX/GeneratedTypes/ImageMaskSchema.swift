import Foundation

/// A cropping mask that is applied to the image before it's shown. The mask's `geometry` is
/// the visible frame, while the image's own `geometry` places the image resource.
/// Decorations are shown relative to the intersection of the mask and the image. If absent,
/// the image isn't cropped.
///
/// The crop applied to an image, clipping the resource to a path within the mask's own
/// geometry.
///
/// The part outside the crop is retained in the file rather than trimmed away. A mask whose
/// path encloses no area would hide the image completely, so it's discarded when it's read,
/// and the image isn't cropped.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Image.Mask for full
/// documentation.
// MARK: - ImageMaskSchema
public struct ImageMaskSchema: Codable, Hashable, Equatable, Sendable {
    /// The geometry of the frame used to crop the image's resource, in the same coordinate space
    /// as the image's own `geometry`. Either this or `path` must be present.
    @Indirect public var geometry: GeometrySchema?
    /// The path used to crop the image's resource, anchored within `geometry` if present. Either
    /// this or `geometry` must be present; if absent and `geometry` is used, the path is assumed
    /// to be rectangular.
    @Indirect public var path: PathSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ImageMaskSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case geometry = "geometry"
        case path = "path"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(geometry: GeometrySchema?, path: PathSchema?, presetIdentifier: String?, typeIdentifier: ImageMaskSchemaTypeIdentifier?, version: String?) {
        self.geometry = geometry
        self.path = path
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ImageMaskSchema convenience initializers and mutators

public extension ImageMaskSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ImageMaskSchema.self, from: data)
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
        geometry: GeometrySchema?? = nil,
        path: PathSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ImageMaskSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ImageMaskSchema {
        return ImageMaskSchema(
            geometry: geometry ?? self.geometry,
            path: path ?? self.path,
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
