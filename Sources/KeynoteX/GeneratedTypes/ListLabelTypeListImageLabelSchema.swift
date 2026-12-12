import Foundation

/// An image bullet.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListLabelType.ListImageLabel
/// for full documentation.
// MARK: - ListLabelTypeListImageLabelSchema
public struct ListLabelTypeListImageLabelSchema: Codable, Hashable, Equatable, Sendable {
    /// The vertical shift of the bullet image from its default position, in points; a positive
    /// value raises it. The default is 0.0.
    public var offset: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The resource containing the image's data.
    @Indirect public var resource: ResourceSchema
    /// The height of the bullet image, as a fraction of the text height at the start of the
    /// paragraph; the image keeps its aspect ratio. The default is 1.0.
    public var scale: Double?
    public let typeIdentifier: ListLabelTypeListImageLabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case offset = "offset"
        case presetIdentifier = "preset_identifier"
        case resource = "resource"
        case scale = "scale"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(offset: Double?, presetIdentifier: String?, resource: ResourceSchema, scale: Double?, typeIdentifier: ListLabelTypeListImageLabelSchemaTypeIdentifier?, version: String?) {
        self.offset = offset
        self.presetIdentifier = presetIdentifier
        self.resource = resource
        self.scale = scale
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ListLabelTypeListImageLabelSchema convenience initializers and mutators

public extension ListLabelTypeListImageLabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListLabelTypeListImageLabelSchema.self, from: data)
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
        offset: Double?? = nil,
        presetIdentifier: String?? = nil,
        resource: ResourceSchema? = nil,
        scale: Double?? = nil,
        typeIdentifier: ListLabelTypeListImageLabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ListLabelTypeListImageLabelSchema {
        return ListLabelTypeListImageLabelSchema(
            offset: offset ?? self.offset,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            resource: resource ?? self.resource,
            scale: scale ?? self.scale,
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
