import Foundation

/// The text run shown as the link.
///
/// A run of text with a single character style.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/TextRun for full
/// documentation.
// MARK: - TextRunSchema
public struct TextRunSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The literal text of this run, shown in the run's character style. It may be empty. A run
    /// is split wherever the character style changes, so the text of a run always has a single
    /// style.
    public var string: String
    /// The character properties for this run. When `preset_identifier` is set, the run inherits
    /// from a stylesheet character style; otherwise, the properties are written in the run
    /// itself.
    @Indirect public var style: CharacterPropertiesSchema?
    public var typeIdentifier: TextRunSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case string = "string"
        case style = "style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, string: String, style: CharacterPropertiesSchema?, typeIdentifier: TextRunSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.string = string
        self.style = style
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TextRunSchema convenience initializers and mutators

public extension TextRunSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TextRunSchema.self, from: data)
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
        string: String? = nil,
        style: CharacterPropertiesSchema?? = nil,
        typeIdentifier: TextRunSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TextRunSchema {
        return TextRunSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            string: string ?? self.string,
            style: style ?? self.style,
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
