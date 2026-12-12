import Foundation

/// Labels rotated by the given number of degrees, measured counterclockwise. The value is
/// written in the range `0` to `360`; a value outside that range is read as the equivalent
/// angle within it. An angle that matches one of the five named straight-axis orientations
/// is written as that case instead.
// MARK: - ChartAxisCommonAxisLabelOrientationSchemaClass
public struct ChartAxisCommonAxisLabelOrientationSchemaClass: Codable, Hashable, Equatable, Sendable {
    public var custom: Double
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartAxisCommonAxisLabelOrientationSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case custom = "custom"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(custom: Double, presetIdentifier: String?, typeIdentifier: ChartAxisCommonAxisLabelOrientationSchemaTypeIdentifier?, version: String?) {
        self.custom = custom
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartAxisCommonAxisLabelOrientationSchemaClass convenience initializers and mutators

public extension ChartAxisCommonAxisLabelOrientationSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartAxisCommonAxisLabelOrientationSchemaClass.self, from: data)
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
        custom: Double? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartAxisCommonAxisLabelOrientationSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartAxisCommonAxisLabelOrientationSchemaClass {
        return ChartAxisCommonAxisLabelOrientationSchemaClass(
            custom: custom ?? self.custom,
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
