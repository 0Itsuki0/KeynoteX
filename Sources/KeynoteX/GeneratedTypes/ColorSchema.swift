import Foundation

/// The color of the stroke. If absent, the stroke is black.
///
/// A color that the reader uses as part of a displayed object, in one of the forms the
/// format supports.
///
/// Every form resolves to a color that can be displayed, so a reader never has to handle one
/// that can't be.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Color for full
/// documentation.
///
/// The background color of the text.
///
/// The stop's color.
///
/// A color laid over the image, usually with an opacity less than 1. The default is none.
///
/// The color of the cast shadow. If absent, the shadow is black.
///
/// The color of the strikethrough line or lines. When it's `null`, the line is drawn in the
/// text's own color; whether a line appears at all comes from `strikethrough`.
///
/// The color of the underline. When it's `null`, the underline is drawn in the text's own
/// color; whether an underline appears at all comes from `underline`.
///
/// The background color behind the paragraph.
///
/// The color applied to list labels and numbers.
///
/// A color given as red, green, blue, and alpha components in a named RGB color space,
/// together with an HDR headroom value.
// MARK: - ColorSchema
public struct ColorSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var rgba: ColorRGBASchema
    public let typeIdentifier: ColorSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case rgba = "rgba"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, rgba: ColorRGBASchema, typeIdentifier: ColorSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.rgba = rgba
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ColorSchema convenience initializers and mutators

public extension ColorSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ColorSchema.self, from: data)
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
        rgba: ColorRGBASchema? = nil,
        typeIdentifier: ColorSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ColorSchema {
        return ColorSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rgba: rgba ?? self.rgba,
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
