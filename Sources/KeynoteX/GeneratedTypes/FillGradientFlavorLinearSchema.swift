import Foundation

/// A gradient that lays out its stops along a straight line.
///
/// `angle` alone fits the line to the filled shape's bounds, so the whole stop range is
/// visible. `start_point`, `end_point`, and `base_natural_size` place it exactly, possibly
/// running past those bounds; the points are in the shape's untransformed space, in points
/// with y increasing downward, and rescale when the object's size differs from
/// `base_natural_size`. Those three are read only together: with any of them missing, the
/// gradient falls back to `angle` and discards the points.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.Gradient.Flavor.Linear
/// for full documentation.
// MARK: - FillGradientFlavorLinearSchema
public struct FillGradientFlavorLinearSchema: Codable, Hashable, Equatable, Sendable {
    /// The angle in degrees at which the gradient runs, in the range `0` to `360` (exclusive)
    /// measured counterclockwise with `0` corresponding to horizontal left-to-right. Ignored if
    /// `start_point`, `end_point`, and `base_natural_size` are all present; `angle` remains the
    /// fallback for version 1.0 readers, which predate those properties. Validation: minimum
    /// value `0`, maximum value `360`.
    public var angle: Double
    /// If present, the size of the rectangle that `start_point` and `end_point` are relative to.
    /// When filling an area, the gradient's start and end points are transformed so that this
    /// size covers the filled area. For details, see `start_point`.
    @Indirect public var baseNaturalSize: SizeSchema?
    /// If present, the end point of the line along which the gradient's colors change, relative
    /// to a rectangle defined by `base_natural_size`. If it's present, it must be combined with
    /// `start_point` and `base_natural_size`. For details, see `start_point`.
    @Indirect public var endPoint: PositionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// If present, the starting point of the line along which the gradient's colors change,
    /// relative to a rectangle defined by `base_natural_size`. If it's present, it must be
    /// combined with `end_point` and `base_natural_size`; when all three are present, they take
    /// precedence over `angle`. Version 1.0 readers ignore it and render from `angle`.
    @Indirect public var startPoint: PositionSchema?
    public var typeIdentifier: FillGradientFlavorLinearSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of
    /// `Fill.Gradient.Flavor.Linear` is 1.1.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case angle = "angle"
        case baseNaturalSize = "base_natural_size"
        case endPoint = "end_point"
        case presetIdentifier = "preset_identifier"
        case startPoint = "start_point"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(angle: Double, baseNaturalSize: SizeSchema?, endPoint: PositionSchema?, presetIdentifier: String?, startPoint: PositionSchema?, typeIdentifier: FillGradientFlavorLinearSchemaTypeIdentifier?, version: String?) {
        self.angle = angle
        self.baseNaturalSize = baseNaturalSize
        self.endPoint = endPoint
        self.presetIdentifier = presetIdentifier
        self.startPoint = startPoint
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: FillGradientFlavorLinearSchema convenience initializers and mutators

public extension FillGradientFlavorLinearSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillGradientFlavorLinearSchema.self, from: data)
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
        angle: Double? = nil,
        baseNaturalSize: SizeSchema?? = nil,
        endPoint: PositionSchema?? = nil,
        presetIdentifier: String?? = nil,
        startPoint: PositionSchema?? = nil,
        typeIdentifier: FillGradientFlavorLinearSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> FillGradientFlavorLinearSchema {
        return FillGradientFlavorLinearSchema(
            angle: angle ?? self.angle,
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
