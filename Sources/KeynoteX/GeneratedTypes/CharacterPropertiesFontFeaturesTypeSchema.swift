import Foundation

/// The font features applied to the text. In Apple Advanced Typography (AAT), typographic
/// effects are achieved through two 16-bit numbers, called a feature and a selector.
///
/// A typographic feature of the font.
///
/// It's named by an Apple Advanced Typography (AAT) feature type and one of that type's
/// settings. The feature types and their settings are listed in [Appendix F of the TrueType
/// Reference
/// Manual](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html).
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/CharacterProperties.FontFeaturesType
/// for full documentation.
// MARK: - CharacterPropertiesFontFeaturesTypeSchema
public struct CharacterPropertiesFontFeaturesTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the AAT font feature type, as listed in the TrueType Reference Manual,
    /// Appendix F.
    public var feature: Int
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The identifier of the setting to apply within the feature type named by `feature`.
    public var selector: Int
    public var typeIdentifier: CharacterPropertiesFontFeaturesTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case feature = "feature"
        case presetIdentifier = "preset_identifier"
        case selector = "selector"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(feature: Int, presetIdentifier: String?, selector: Int, typeIdentifier: CharacterPropertiesFontFeaturesTypeSchemaTypeIdentifier?, version: String?) {
        self.feature = feature
        self.presetIdentifier = presetIdentifier
        self.selector = selector
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: CharacterPropertiesFontFeaturesTypeSchema convenience initializers and mutators

public extension CharacterPropertiesFontFeaturesTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CharacterPropertiesFontFeaturesTypeSchema.self, from: data)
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
        feature: Int? = nil,
        presetIdentifier: String?? = nil,
        selector: Int? = nil,
        typeIdentifier: CharacterPropertiesFontFeaturesTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> CharacterPropertiesFontFeaturesTypeSchema {
        return CharacterPropertiesFontFeaturesTypeSchema(
            feature: feature ?? self.feature,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            selector: selector ?? self.selector,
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
