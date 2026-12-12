import Foundation

/// The placeholder the object acts as, predefined or tagged. Setting it marks the object as
/// a placeholder. A tagged placeholder is always shown, and `PlaceholderDefinition` gives
/// the restrictions on a predefined one. When several objects use the same predefined
/// placeholder, only the first is kept and the rest are dropped from the slide without a
/// warning.
///
/// The placeholder an object acts as on its slide.
///
/// It's either one of the predefined placeholders that a layout can turn on and off, or a
/// placeholder identified by a custom tag.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/SlideObject.PlaceholderInfo
/// for full documentation.
///
/// One of the predefined placeholders that someone can turn on and off on any slide.
///
/// A placeholder that has a tag associated with it. It can be an image, a movie, a shape, or
/// a text box.
// MARK: - SlideObjectPlaceholderInfoSchema
public struct SlideObjectPlaceholderInfoSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var defined: SlideObjectPlaceholderInfoPlaceholderDefinitionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: SlideObjectPlaceholderInfoSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var tagged: String?

    public enum CodingKeys: String, CodingKey {
        case defined = "defined"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case tagged = "tagged"
    }

    public init(defined: SlideObjectPlaceholderInfoPlaceholderDefinitionSchema?, presetIdentifier: String?, typeIdentifier: SlideObjectPlaceholderInfoSchemaTypeIdentifier?, version: String?, tagged: String?) {
        self.defined = defined
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.tagged = tagged
    }
}

// MARK: SlideObjectPlaceholderInfoSchema convenience initializers and mutators

public extension SlideObjectPlaceholderInfoSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideObjectPlaceholderInfoSchema.self, from: data)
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
        defined: SlideObjectPlaceholderInfoPlaceholderDefinitionSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: SlideObjectPlaceholderInfoSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        tagged: String?? = nil
    ) -> SlideObjectPlaceholderInfoSchema {
        return SlideObjectPlaceholderInfoSchema(
            defined: defined ?? self.defined,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            tagged: tagged ?? self.tagged
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
