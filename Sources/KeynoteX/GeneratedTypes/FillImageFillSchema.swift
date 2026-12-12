import Foundation

/// An image that the reader uses to fill an area.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.ImageFill for
/// full documentation.
// MARK: - FillImageFillSchema
public struct FillImageFillSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The resource containing the image fill's data.
    @Indirect public var resource: ResourceSchema
    /// A scale applied to the image resource's natural size, as a percentage in the range `10`
    /// to `200`; a value of 100 shows the image at its natural size. Used only when `technique`
    /// is `natural_size` or `tile`. Validation: minimum value `10`, maximum value `200`.
    public var scalePercent: Double?
    /// How the image fill covers the filled area.
    public var technique: FillImageFillTechniqueSchema
    /// A color laid over the image, usually with an opacity less than 1. The default is none.
    @Indirect public var tintColor: ColorSchema?
    public var typeIdentifier: FillImageFillSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case resource = "resource"
        case scalePercent = "scale_percent"
        case technique = "technique"
        case tintColor = "tint_color"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, resource: ResourceSchema, scalePercent: Double?, technique: FillImageFillTechniqueSchema, tintColor: ColorSchema?, typeIdentifier: FillImageFillSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.resource = resource
        self.scalePercent = scalePercent
        self.technique = technique
        self.tintColor = tintColor
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: FillImageFillSchema convenience initializers and mutators

public extension FillImageFillSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillImageFillSchema.self, from: data)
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
        resource: ResourceSchema? = nil,
        scalePercent: Double?? = nil,
        technique: FillImageFillTechniqueSchema? = nil,
        tintColor: ColorSchema?? = nil,
        typeIdentifier: FillImageFillSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> FillImageFillSchema {
        return FillImageFillSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            resource: resource ?? self.resource,
            scalePercent: scalePercent ?? self.scalePercent,
            technique: technique ?? self.technique,
            tintColor: tintColor ?? self.tintColor,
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
