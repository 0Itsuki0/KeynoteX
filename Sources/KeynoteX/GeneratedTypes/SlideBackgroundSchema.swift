import Foundation

/// The layout's background. Slides based on this layout inherit it unless they specify their
/// own background. A background that can't be read (for example, a background image that is
/// missing or isn't a valid image) removes the whole layout, including everything on it, and
/// a warning is reported; slides that would have used the layout are given a different one
/// (see `Slide.layout`).
///
/// The background of a slide.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/SlideBackground for
/// full documentation.
///
/// Define the slide background as a color, gradient, or image, which overrides the default
/// background inherited from the layout. A value of `null` removes the background entirely;
/// if you omit the key, the slide retains the background associated with the specified
/// layout.
///
/// A static color, gradient, or image fill. When Keynote exports a presentation, it writes a
/// dynamic background as this case too: an image fill holding one still frame of it, or a
/// color fill when that frame can't be drawn.
// MARK: - SlideBackgroundSchema
public struct SlideBackgroundSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var standard: FillSchema
    public let typeIdentifier: SlideBackgroundSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case standard = "standard"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, standard: FillSchema, typeIdentifier: SlideBackgroundSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.standard = standard
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: SlideBackgroundSchema convenience initializers and mutators

public extension SlideBackgroundSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideBackgroundSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        standard: FillSchema? = nil,
        typeIdentifier: SlideBackgroundSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> SlideBackgroundSchema {
        return SlideBackgroundSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            standard: standard ?? self.standard,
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
