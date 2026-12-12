import Foundation

/// A cropping path applied to the image before it's shown, removing the image's background.
///
/// A masking path applied to an image to clip out its background, with only the area it
/// encloses shown.
///
/// A `path` that comes out empty, encloses no area, or lies outside the image is discarded,
/// and the image keeps its background.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Image.InstantAlphaPath
/// for full documentation.
// MARK: - ImageInstantAlphaPathSchema
public struct ImageInstantAlphaPathSchema: Codable, Hashable, Equatable, Sendable {
    /// The outline of the visible area, in the syntax of an SVG `<path>` element's `d`
    /// attribute, with these differences: only the moveto (`M`), lineto (`L`), cubic and
    /// quadratic curveto (`C` and `Q`), and closepath (`Z`) commands are read; every segment
    /// must have its own command letter; separators must be spaces; and a lowercase command is
    /// read as absolute rather than relative. The value must begin with a moveto command.
    /// Reading stops at the first token that can't be read; the outline up to there is kept,
    /// including the interrupted segment, with its missing numbers taken as 0.
    public var path: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// If present, `path` is treated as relative to a rectangle at the origin with this size,
    /// and then stretched to cover the natural size of the image. If absent, it's assumed to
    /// equal the natural size of the image.
    @Indirect public var size: SizeSchema?
    public var typeIdentifier: ImageInstantAlphaPathSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case path = "path"
        case presetIdentifier = "preset_identifier"
        case size = "size"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(path: String, presetIdentifier: String?, size: SizeSchema?, typeIdentifier: ImageInstantAlphaPathSchemaTypeIdentifier?, version: String?) {
        self.path = path
        self.presetIdentifier = presetIdentifier
        self.size = size
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ImageInstantAlphaPathSchema convenience initializers and mutators

public extension ImageInstantAlphaPathSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ImageInstantAlphaPathSchema.self, from: data)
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
        size: SizeSchema?? = nil,
        typeIdentifier: ImageInstantAlphaPathSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ImageInstantAlphaPathSchema {
        return ImageInstantAlphaPathSchema(
            path: path ?? self.path,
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
