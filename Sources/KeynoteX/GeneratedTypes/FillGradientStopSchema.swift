import Foundation

/// One color in the gradient, and its position along it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.Gradient.Stop for
/// full documentation.
// MARK: - FillGradientStopSchema
public struct FillGradientStopSchema: Codable, Hashable, Equatable, Sendable {
    /// The stop's color.
    @Indirect public var color: ColorSchema
    /// The position of the stop within the entire gradient, in the range `0` to `1`. Each stop
    /// must have its position at or after the position of the previous stop. Validation: minimum
    /// value `0`, maximum value `1`.
    public var fraction: Double
    /// A position between the stop and the following stop that defines where the halfway blend
    /// of the two stops' colors falls, as a fraction of the distance between them. An inflection
    /// of 0.5 blends two stops evenly; lower values pull the blend toward the stop, and higher
    /// values toward the following stop. Has no effect on the last stop. Validation: minimum
    /// value `0`, maximum value `1`.
    public var inflection: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: FillGradientStopSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case color = "color"
        case fraction = "fraction"
        case inflection = "inflection"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(color: ColorSchema, fraction: Double, inflection: Double?, presetIdentifier: String?, typeIdentifier: FillGradientStopSchemaTypeIdentifier?, version: String?) {
        self.color = color
        self.fraction = fraction
        self.inflection = inflection
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: FillGradientStopSchema convenience initializers and mutators

public extension FillGradientStopSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(FillGradientStopSchema.self, from: data)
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
        color: ColorSchema? = nil,
        fraction: Double? = nil,
        inflection: Double?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: FillGradientStopSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> FillGradientStopSchema {
        return FillGradientStopSchema(
            color: color ?? self.color,
            fraction: fraction ?? self.fraction,
            inflection: inflection ?? self.inflection,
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
