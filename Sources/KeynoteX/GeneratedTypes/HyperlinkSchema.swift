import Foundation

/// The link destination.
///
/// A clickable link attached to text.
///
/// The target is a URL, a jump to another slide in the same presentation, a file, or an
/// opaque program action.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Hyperlink for full
/// documentation.
///
/// A relative or absolute file path or a file URL.
///
/// An opaque action.
///
/// The recognized value is `exit_slideshow`, which exits the slideshow. Keynote preserves
/// unrecognized values verbatim and produces a warning on import.
///
/// A jump to another slide in the same presentation.
///
/// An absolute URL with any scheme other than `file:`, such as `https://...`, `mailto:...`,
/// `tel:+...`, or `keynote://...`.
// MARK: - HyperlinkSchema
public struct HyperlinkSchema: Codable, Hashable, Equatable, Sendable {
    public var file: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: HyperlinkSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var program: String?
    public var slideJump: HyperlinkSlideTargetSchema?
    public var url: String?

    public enum CodingKeys: String, CodingKey {
        case file = "file"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case program = "program"
        case slideJump = "slide_jump"
        case url = "url"
    }

    public init(file: String?, presetIdentifier: String?, typeIdentifier: HyperlinkSchemaTypeIdentifier?, version: String?, program: String?, slideJump: HyperlinkSlideTargetSchema?, url: String?) {
        self.file = file
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.program = program
        self.slideJump = slideJump
        self.url = url
    }
}

// MARK: HyperlinkSchema convenience initializers and mutators

public extension HyperlinkSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(HyperlinkSchema.self, from: data)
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
        file: String?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: HyperlinkSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        program: String?? = nil,
        slideJump: HyperlinkSlideTargetSchema?? = nil,
        url: String?? = nil
    ) -> HyperlinkSchema {
        return HyperlinkSchema(
            file: file ?? self.file,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            program: program ?? self.program,
            slideJump: slideJump ?? self.slideJump,
            url: url ?? self.url
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
