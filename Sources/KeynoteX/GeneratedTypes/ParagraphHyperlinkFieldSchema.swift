import Foundation

/// A link with styled display text.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Paragraph.HyperlinkField
/// for full documentation.
// MARK: - ParagraphHyperlinkFieldSchema
public struct ParagraphHyperlinkFieldSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The text run shown as the link.
    @Indirect public var run: TextRunSchema
    /// The link destination.
    @Indirect public var target: HyperlinkSchema
    public let typeIdentifier: ParagraphHyperlinkFieldSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case run = "run"
        case target = "target"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, run: TextRunSchema, target: HyperlinkSchema, typeIdentifier: ParagraphHyperlinkFieldSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.run = run
        self.target = target
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ParagraphHyperlinkFieldSchema convenience initializers and mutators

public extension ParagraphHyperlinkFieldSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ParagraphHyperlinkFieldSchema.self, from: data)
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
        run: TextRunSchema? = nil,
        target: HyperlinkSchema? = nil,
        typeIdentifier: ParagraphHyperlinkFieldSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ParagraphHyperlinkFieldSchema {
        return ParagraphHyperlinkFieldSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            run: run ?? self.run,
            target: target ?? self.target,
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
