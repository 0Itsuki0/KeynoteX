import Foundation

/// The predefined placeholder an object fills.
///
/// Only a shape or a text box is accepted, and one with `is_visible` set to `false` is still
/// used as the placeholder, keeping its geometry, style, and text. An object of any other
/// kind leaves the placeholder unfilled: it stays on the slide as ordinary content while
/// `is_visible` is `true`, and is dropped altogether when it's `false`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/SlideObject.PlaceholderInfo.PlaceholderDefinition
/// for full documentation.
// MARK: - SlideObjectPlaceholderInfoPlaceholderDefinitionSchema
public struct SlideObjectPlaceholderInfoPlaceholderDefinitionSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether this placeholder is turned on for the slide. The default is `true`. When it's
    /// `false`, the entry is still listed in `Slide.contents`, with its geometry and text, but
    /// isn't shown.
    public var isVisible: Bool?
    /// The predefined placeholder this object fills.
    public var kind: SlideObjectPlaceholderInfoPlaceholderDefinitionKindSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: SlideObjectPlaceholderInfoPlaceholderDefinitionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case isVisible = "is_visible"
        case kind = "kind"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(isVisible: Bool?, kind: SlideObjectPlaceholderInfoPlaceholderDefinitionKindSchema, presetIdentifier: String?, typeIdentifier: SlideObjectPlaceholderInfoPlaceholderDefinitionSchemaTypeIdentifier?, version: String?) {
        self.isVisible = isVisible
        self.kind = kind
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: SlideObjectPlaceholderInfoPlaceholderDefinitionSchema convenience initializers and mutators

public extension SlideObjectPlaceholderInfoPlaceholderDefinitionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideObjectPlaceholderInfoPlaceholderDefinitionSchema.self, from: data)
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
        isVisible: Bool?? = nil,
        kind: SlideObjectPlaceholderInfoPlaceholderDefinitionKindSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: SlideObjectPlaceholderInfoPlaceholderDefinitionSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> SlideObjectPlaceholderInfoPlaceholderDefinitionSchema {
        return SlideObjectPlaceholderInfoPlaceholderDefinitionSchema(
            isVisible: isVisible ?? self.isVisible,
            kind: kind ?? self.kind,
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
