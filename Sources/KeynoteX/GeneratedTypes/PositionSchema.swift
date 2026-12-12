import Foundation

/// If present, the end point of the line along which the gradient's colors change, relative
/// to a rectangle defined by `base_natural_size`. If it's present, it must be combined with
/// `start_point` and `base_natural_size`. For details, see `start_point`.
///
/// A point, in points, in whichever coordinate space the property using it defines, measured
/// downward from that space's top-left corner.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Position for full
/// documentation.
///
/// If present, the starting point of the line along which the gradient's colors change,
/// relative to a rectangle defined by `base_natural_size`. If it's present, it must be
/// combined with `end_point` and `base_natural_size`; when all three are present, they take
/// precedence over `angle`. Version 1.0 readers ignore it and render from `angle`.
///
/// A point on the outer edge of the radial gradient, relative to a rectangle defined by
/// `base_natural_size`. Together with `start_point`, it sets the gradient's radius and
/// direction.
///
/// The center point of the radial gradient, relative to a rectangle defined by
/// `base_natural_size`.
///
/// The top-left corner of the object's axis-aligned bounding box, measured after rotation is
/// applied. Coordinates are absolute within the containing slide, even for an object nested
/// inside a group.
///
/// Where this end of the line stops, unless `anchor` attaches it to an object. Although it's
/// marked optional, omitting it drops the whole line, even when `anchor` is present. For an
/// attached end, give the object's center, so a curved line bows where its `line_type` puts
/// it.
///
/// The top-left corner of the rectangle.
// MARK: - PositionSchema
public struct PositionSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: PositionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The horizontal coordinate, in points, increasing to the right.
    public var x: Double
    /// The vertical coordinate, in points, increasing downward.
    public var y: Double

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case x = "x"
        case y = "y"
    }

    public init(presetIdentifier: String?, typeIdentifier: PositionSchemaTypeIdentifier?, version: String?, x: Double, y: Double) {
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.x = x
        self.y = y
    }
}

// MARK: PositionSchema convenience initializers and mutators

public extension PositionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PositionSchema.self, from: data)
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
        typeIdentifier: PositionSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        x: Double? = nil,
        y: Double? = nil
    ) -> PositionSchema {
        return PositionSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            x: x ?? self.x,
            y: y ?? self.y
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
