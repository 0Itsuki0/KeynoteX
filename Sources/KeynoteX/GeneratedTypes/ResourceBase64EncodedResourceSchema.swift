import Foundation

/// A resource whose bytes are carried as Base64 in the resource itself, so the JSON needs no
/// companion files.
///
/// If `string` doesn't decode, what happens depends on where the resource is used (see
/// `Resource`).
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Resource.Base64EncodedResource
/// for full documentation.
// MARK: - ResourceBase64EncodedResourceSchema
public struct ResourceBase64EncodedResourceSchema: Codable, Hashable, Equatable, Sendable {
    /// The filename shown for the resource, including its filename extension, in the user
    /// interface. It becomes the name of the resource decoded from `string`.
    public var filename: String
    /// Additional metadata for premium resources from the Content Hub.
    @Indirect public var premiumResourceInfo: ResourcePremiumResourceInfoSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The resource's bytes as a Base64-encoded string. If the string can't be decoded, reading
    /// fails.
    public var string: String
    public var typeIdentifier: ResourceBase64EncodedResourceSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of
    /// `Resource.Base64EncodedResource` is 2.0.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case filename = "filename"
        case premiumResourceInfo = "premium_resource_info"
        case presetIdentifier = "preset_identifier"
        case string = "string"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(filename: String, premiumResourceInfo: ResourcePremiumResourceInfoSchema?, presetIdentifier: String?, string: String, typeIdentifier: ResourceBase64EncodedResourceSchemaTypeIdentifier?, version: String?) {
        self.filename = filename
        self.premiumResourceInfo = premiumResourceInfo
        self.presetIdentifier = presetIdentifier
        self.string = string
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ResourceBase64EncodedResourceSchema convenience initializers and mutators

public extension ResourceBase64EncodedResourceSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ResourceBase64EncodedResourceSchema.self, from: data)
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
        filename: String? = nil,
        premiumResourceInfo: ResourcePremiumResourceInfoSchema?? = nil,
        presetIdentifier: String?? = nil,
        string: String? = nil,
        typeIdentifier: ResourceBase64EncodedResourceSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ResourceBase64EncodedResourceSchema {
        return ResourceBase64EncodedResourceSchema(
            filename: filename ?? self.filename,
            premiumResourceInfo: premiumResourceInfo ?? self.premiumResourceInfo,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            string: string ?? self.string,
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
