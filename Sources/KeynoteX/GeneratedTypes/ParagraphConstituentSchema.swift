import Foundation

/// An element of a paragraph's contents.
///
/// Each element is a run of text, an inline object, or a link.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Paragraph.Constituent
/// for full documentation.
///
/// A link.
///
/// An inline object.
///
/// An object that can't be imported (for example, a movie the device can't play) isn't
/// dropped on its own. In the text of a text box or shape, the whole text box or shape is
/// removed, including all of its text; in a slide's presenter notes, such an object stops
/// the document from loading.
///
/// A run of text in the same style.
// MARK: - ParagraphConstituentSchema
public struct ParagraphConstituentSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var hyperlink: ParagraphHyperlinkFieldSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ParagraphConstituentSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var inlineObject: CanvasObjectSchema?
    @Indirect public var run: TextRunSchema?

    public enum CodingKeys: String, CodingKey {
        case hyperlink = "hyperlink"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case inlineObject = "inline_object"
        case run = "run"
    }

    public init(hyperlink: ParagraphHyperlinkFieldSchema?, presetIdentifier: String?, typeIdentifier: ParagraphConstituentSchemaTypeIdentifier?, version: String?, inlineObject: CanvasObjectSchema?, run: TextRunSchema?) {
        self.hyperlink = hyperlink
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.inlineObject = inlineObject
        self.run = run
    }
}

// MARK: ParagraphConstituentSchema convenience initializers and mutators

public extension ParagraphConstituentSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ParagraphConstituentSchema.self, from: data)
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
        hyperlink: ParagraphHyperlinkFieldSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ParagraphConstituentSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        inlineObject: CanvasObjectSchema?? = nil,
        run: TextRunSchema?? = nil
    ) -> ParagraphConstituentSchema {
        return ParagraphConstituentSchema(
            hyperlink: hyperlink ?? self.hyperlink,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            inlineObject: inlineObject ?? self.inlineObject,
            run: run ?? self.run
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
