import Foundation

/// The text of the title or caption.
///
/// A body of text, such as the text of a text box, a table cell, or a slide's presenter
/// notes.
///
/// It's carried in exactly one of these forms. The text-run form is accepted when supplying
/// text, but Keynote always writes text as paragraphs or a plain string.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Text for full
/// documentation.
///
/// The text inside the shape.
///
/// The text in the text box.
///
/// The slide's presenter notes contains only text. Keynote removes inline objects with a
/// warning, except for connection lines and non-table objects with an identifier, which
/// prevent the document from loading. Image bullets whose image is missing and inline
/// objects that aren't importable also halt loading, in contrast to slides, where they
/// merely remove the text box. A paragraph that lacks a `Paragraph.style` defaults to the
/// theme's Presenter Notes style, or the presentation's custom style if previously
/// overridden, and Keynote omits `Paragraph.style` for paragraphs that already use the
/// presentation's Presenter Notes style.
///
/// An array of paragraphs of text.
///
/// A string of Unicode text.
///
/// An array of runs of text.
// MARK: - TextSchema
public struct TextSchema: Codable, Hashable, Equatable, Sendable {
    public var paragraphs: [ParagraphSchema]?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TextSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var string: String?
    public var textRuns: [TextRunSchema]?

    public enum CodingKeys: String, CodingKey {
        case paragraphs = "paragraphs"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case string = "string"
        case textRuns = "text_runs"
    }

    public init(paragraphs: [ParagraphSchema]?, presetIdentifier: String?, typeIdentifier: TextSchemaTypeIdentifier?, version: String?, string: String?, textRuns: [TextRunSchema]?) {
        self.paragraphs = paragraphs
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.string = string
        self.textRuns = textRuns
    }
}

// MARK: TextSchema convenience initializers and mutators

public extension TextSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TextSchema.self, from: data)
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
        paragraphs: [ParagraphSchema]?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TextSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        string: String?? = nil,
        textRuns: [TextRunSchema]?? = nil
    ) -> TextSchema {
        return TextSchema(
            paragraphs: paragraphs ?? self.paragraphs,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            string: string ?? self.string,
            textRuns: textRuns ?? self.textRuns
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
