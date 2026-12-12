import Foundation

/// Additional metadata for premium resources from the Content Hub.
///
/// Additional metadata that marks a resource as premium content that the reader originally
/// sourced from the content hub.
///
/// It carries the watermarking terms attached to the resource.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Resource.PremiumResourceInfo
/// for full documentation.
// MARK: - ResourcePremiumResourceInfoSchema
public struct ResourcePremiumResourceInfoSchema: Codable, Hashable, Equatable, Sendable {
    /// The UUID of the premium resource's asset in the media library, written as a standard UUID
    /// string. If the value isn't a valid UUID, it's ignored, and the resource then loses its
    /// media library association and its watermark information.
    public var assetUUID: String
    /// Whether the resource was edited or otherwise derived from its original Content Hub data;
    /// if `false`, it's the unmodified original.
    public var isDerivedAsset: Bool
    /// Whether the resource may be shown with a watermark for customers without an active
    /// subscription. When the document is read, the resource is treated as newly added, so such
    /// a customer can see a watermark on media that the original presentation showed without one.
    public var mayNeedWatermark: Bool
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ResourcePremiumResourceInfoSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case assetUUID = "asset_uuid"
        case isDerivedAsset = "is_derived_asset"
        case mayNeedWatermark = "may_need_watermark"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(assetUUID: String, isDerivedAsset: Bool, mayNeedWatermark: Bool, presetIdentifier: String?, typeIdentifier: ResourcePremiumResourceInfoSchemaTypeIdentifier?, version: String?) {
        self.assetUUID = assetUUID
        self.isDerivedAsset = isDerivedAsset
        self.mayNeedWatermark = mayNeedWatermark
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ResourcePremiumResourceInfoSchema convenience initializers and mutators

public extension ResourcePremiumResourceInfoSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ResourcePremiumResourceInfoSchema.self, from: data)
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
        assetUUID: String? = nil,
        isDerivedAsset: Bool? = nil,
        mayNeedWatermark: Bool? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ResourcePremiumResourceInfoSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ResourcePremiumResourceInfoSchema {
        return ResourcePremiumResourceInfoSchema(
            assetUUID: assetUUID ?? self.assetUUID,
            isDerivedAsset: isDerivedAsset ?? self.isDerivedAsset,
            mayNeedWatermark: mayNeedWatermark ?? self.mayNeedWatermark,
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
