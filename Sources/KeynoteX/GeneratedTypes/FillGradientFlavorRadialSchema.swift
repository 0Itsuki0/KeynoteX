import Foundation

/// A gradient that spreads its stops outward from a center point, with a second point fixing
/// the radius and the direction of the outer edge.
///
/// Both points are in the filled shape's untransformed space, in points with y increasing
/// downward; `base_natural_size` is the size that space was captured at, so the gradient
/// rescales when the object's size differs from it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.Gradient.Flavor.Radial
/// for full documentation.
// MARK: - FillGradientFlavorRadialSchema
public struct FillGradientFlavorRadialSchema: Codable, Hashable, Equatable, Sendable {
    /// The size of the rectangle that `start_point` and `end_point` are relative to. When
    /// filling an area, the gradient's start and end points are transformed so that this size
    /// covers the filled area.
    @Indirect public var baseNaturalSize: SizeSchema
    /// A point on the outer edge of the radial gradient, relative to a rectangle defined by
    /// `base_natural_size`. Together with `start_point`, it sets the gradient's radius and
    /// direction.
    @Indirect public var endPoint: PositionSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The center point of the radial gradient, relative to a rectangle defined by
    /// `base_natural_size`.
    @Indirect public var startPoint: PositionSchema
    public var typeIdentifier: FillGradientFlavorRadialSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case baseNaturalSize = "base_natural_size"
        case endPoint = "end_point"
        case presetIdentifier = "preset_identifier"
        case startPoint = "start_point"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(baseNaturalSize: SizeSchema, endPoint: PositionSchema, presetIdentifier: String?, startPoint: PositionSchema, typeIdentifier: FillGradientFlavorRadialSchemaTypeIdentifier?, version: String?) {
        self.baseNaturalSize = baseNaturalSize
        self.endPoint = endPoint
        self.presetIdentifier = presetIdentifier
        self.startPoint = startPoint
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: FillGradientFlavorRadialSchema convenience initializers and mutators

public extension FillGradientFlavorRadialSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillGradientFlavorRadialSchema.self, from: data)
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
        baseNaturalSize: SizeSchema? = nil,
        endPoint: PositionSchema? = nil,
        presetIdentifier: String?? = nil,
        startPoint: PositionSchema? = nil,
        typeIdentifier: FillGradientFlavorRadialSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> FillGradientFlavorRadialSchema {
        return FillGradientFlavorRadialSchema(
            baseNaturalSize: baseNaturalSize ?? self.baseNaturalSize,
            endPoint: endPoint ?? self.endPoint,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            startPoint: startPoint ?? self.startPoint,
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
