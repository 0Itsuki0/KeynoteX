import Foundation

/// References the `Slide.identifier` of a slide in the same presentation. The value is
/// stored exactly as supplied, and reading a presentation assigns every slide a fresh
/// identifier, so a link whose value matches no identifier in the document being read does
/// nothing when it's followed.
// MARK: - HyperlinkSlideTargetSchemaClass
public struct HyperlinkSlideTargetSchemaClass: Codable, Hashable, Equatable, Sendable {
    public var byIdentifier: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: HyperlinkSlideTargetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case byIdentifier = "by_identifier"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(byIdentifier: String, presetIdentifier: String?, typeIdentifier: HyperlinkSlideTargetSchemaTypeIdentifier?, version: String?) {
        self.byIdentifier = byIdentifier
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: HyperlinkSlideTargetSchemaClass convenience initializers and mutators

public extension HyperlinkSlideTargetSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(HyperlinkSlideTargetSchemaClass.self, from: data)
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
        byIdentifier: String? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: HyperlinkSlideTargetSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> HyperlinkSlideTargetSchemaClass {
        return HyperlinkSlideTargetSchemaClass(
            byIdentifier: byIdentifier ?? self.byIdentifier,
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
