import Foundation

/// A fill with a continuous gradient between two or more colors.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.Gradient for full
/// documentation.
// MARK: - FillGradientSchema
public struct FillGradientSchema: Codable, Hashable, Equatable, Sendable {
    /// The kind of gradient, linear or radial, along with the geometry that positions it.
    @Indirect public var flavor: FillGradientFlavorSchema
    /// Whether the gradient is an advanced gradient. It's independent of the linear or radial
    /// `flavor` and doesn't affect rendering.
    public var isAdvanced: Bool?
    /// The opacity of the gradient, in the range `0` to `1`. Validation: minimum value `0`,
    /// maximum value `1`.
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The color stops that define the gradient, ordered from the start of the gradient to its
    /// end. A gradient must have at least two stops. An array with fewer than two stops is
    /// padded to two on read; an empty one produces a fully transparent gradient. If a stop's
    /// `fraction` isn't greater than the previous stop's, it's shown immediately after the
    /// previous stop.
    public var stops: [FillGradientStopSchema]
    public var typeIdentifier: FillGradientSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of `Fill.Gradient` is
    /// 1.1.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case flavor = "flavor"
        case isAdvanced = "is_advanced"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case stops = "stops"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(flavor: FillGradientFlavorSchema, isAdvanced: Bool?, opacity: Double?, presetIdentifier: String?, stops: [FillGradientStopSchema], typeIdentifier: FillGradientSchemaTypeIdentifier?, version: String?) {
        self.flavor = flavor
        self.isAdvanced = isAdvanced
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.stops = stops
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: FillGradientSchema convenience initializers and mutators

public extension FillGradientSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillGradientSchema.self, from: data)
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
        flavor: FillGradientFlavorSchema? = nil,
        isAdvanced: Bool?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        stops: [FillGradientStopSchema]? = nil,
        typeIdentifier: FillGradientSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> FillGradientSchema {
        return FillGradientSchema(
            flavor: flavor ?? self.flavor,
            isAdvanced: isAdvanced ?? self.isAdvanced,
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            stops: stops ?? self.stops,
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
