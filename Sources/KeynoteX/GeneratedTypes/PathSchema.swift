import Foundation

/// The path used to crop the image's resource, anchored within `geometry` if present. Either
/// this or `geometry` must be present; if absent and `geometry` is used, the path is assumed
/// to be rectangular.
///
/// A path that traces the outline of a shape or of an image's mask.
///
/// Only one form is defined so far; later versions of the format can add others without
/// changing how a shape or an image mask refers to its outline.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Path for full
/// documentation.
///
/// The path that forms the shape's outline. Either this value or `geometry` must be present.
/// If absent, Keynote assume this shape to be a rectangle the same size as `geometry`.
///
/// A path described by an SVG path string. This is the only supported path representation.
// MARK: - PathSchema
public struct PathSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var bezier: PathBezierPathSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: PathSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bezier = "bezier"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bezier: PathBezierPathSchema, presetIdentifier: String?, typeIdentifier: PathSchemaTypeIdentifier?, version: String?) {
        self.bezier = bezier
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: PathSchema convenience initializers and mutators

public extension PathSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PathSchema.self, from: data)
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
        bezier: PathBezierPathSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: PathSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> PathSchema {
        return PathSchema(
            bezier: bezier ?? self.bezier,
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
