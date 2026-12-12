import Foundation

/// A path as an SVG path string, together with the coordinate space in which its points are
/// expressed.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Path.BezierPath for
/// full documentation.
// MARK: - PathBezierPathSchema
public struct PathBezierPathSchema: Codable, Hashable, Equatable, Sendable {
    /// The path as SVG path data: the value of the `d` attribute of a `<path>` element; it must
    /// be non-empty and must begin with a moveto command. Any standard path command is accepted
    /// when reading, but only absolute moveto, lineto, curveto, and closepath commands are
    /// produced when writing, so the exact command sequence isn't guaranteed to be preserved.
    public var path: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// If present, `path` is treated as relative to this rectangle, and then stretched
    /// proportionally to cover the bounding box of the owner's geometry (`Image.Mask.geometry`
    /// for an image mask) before the owner's flip and rotation apply. The owner's size and
    /// position then become the bounds of the mapped path, so when `space` differs from the
    /// path's tight bounds, the owner's written size and position aren't preserved, unless the
    /// owner sizes itself to fit its text. When absent, the path's tight bounds are used. When
    /// the owner has no geometry, `space` must equal those bounds, and the points are then
    /// absolute coordinates in the containing slide.
    @Indirect public var space: RectSchema?
    public let typeIdentifier: PathBezierPathSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case path = "path"
        case presetIdentifier = "preset_identifier"
        case space = "space"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(path: String, presetIdentifier: String?, space: RectSchema?, typeIdentifier: PathBezierPathSchemaTypeIdentifier?, version: String?) {
        self.path = path
        self.presetIdentifier = presetIdentifier
        self.space = space
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: PathBezierPathSchema convenience initializers and mutators

public extension PathBezierPathSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PathBezierPathSchema.self, from: data)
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
        path: String? = nil,
        presetIdentifier: String?? = nil,
        space: RectSchema?? = nil,
        typeIdentifier: PathBezierPathSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> PathBezierPathSchema {
        return PathBezierPathSchema(
            path: path ?? self.path,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            space: space ?? self.space,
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
