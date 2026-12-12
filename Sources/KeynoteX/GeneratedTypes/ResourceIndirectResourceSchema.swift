import Foundation

/// A resource whose bytes are stored in a separate file rather than in the JSON.
///
/// In a `.keyx` file, the `identifier` names a file in the archive's `Data` directory. A
/// name the reader can't resolve is an error rather than an empty asset; what happens then
/// depends on where the resource is used (see `Resource`).
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Resource.IndirectResource
/// for full documentation.
// MARK: - ResourceIndirectResourceSchema
public struct ResourceIndirectResourceSchema: Codable, Hashable, Equatable, Sendable {
    /// The filename shown for the resource, including its filename extension, in the user
    /// interface. This value need not match `identifier`; see `identifier` for what happens when
    /// that's absent. The extension is significant: it's preserved when the resource is stored.
    public var filename: String
    /// The name of the file inside the archive's `Data` directory that contains the data for
    /// this resource. If missing, `filename` is used as the identifier. When no data can be
    /// found for it, the resource can't be loaded (see `Resource` for what happens then).
    public var identifier: String?
    /// Additional metadata for premium resources from the Content Hub.
    @Indirect public var premiumResourceInfo: ResourcePremiumResourceInfoSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ResourceIndirectResourceSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of
    /// `Resource.IndirectResource` is 2.0.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case filename = "filename"
        case identifier = "identifier"
        case premiumResourceInfo = "premium_resource_info"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(filename: String, identifier: String?, premiumResourceInfo: ResourcePremiumResourceInfoSchema?, presetIdentifier: String?, typeIdentifier: ResourceIndirectResourceSchemaTypeIdentifier?, version: String?) {
        self.filename = filename
        self.identifier = identifier
        self.premiumResourceInfo = premiumResourceInfo
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ResourceIndirectResourceSchema convenience initializers and mutators

public extension ResourceIndirectResourceSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ResourceIndirectResourceSchema.self, from: data)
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
        identifier: String?? = nil,
        premiumResourceInfo: ResourcePremiumResourceInfoSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ResourceIndirectResourceSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ResourceIndirectResourceSchema {
        return ResourceIndirectResourceSchema(
            filename: filename ?? self.filename,
            identifier: identifier ?? self.identifier,
            premiumResourceInfo: premiumResourceInfo ?? self.premiumResourceInfo,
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
