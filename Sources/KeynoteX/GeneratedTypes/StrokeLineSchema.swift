import Foundation

/// A stroke or border that the reader draws as a line in one of several styles.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stroke.Line for full
/// documentation.
// MARK: - StrokeLineSchema
public struct StrokeLineSchema: Codable, Hashable, Equatable, Sendable {
    /// The color of the stroke. If absent, the stroke is black.
    @Indirect public var color: ColorSchema?
    /// The pattern of the stroke: solid, dashed, or one of several brush styles.
    public var pattern: StrokeLinePatternSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: StrokeLineSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The width of the stroke, in points. Validation: minimum value `0.25`, maximum value `100`.
    public var width: Double?

    public enum CodingKeys: String, CodingKey {
        case color = "color"
        case pattern = "pattern"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case width = "width"
    }

    public init(color: ColorSchema?, pattern: StrokeLinePatternSchema?, presetIdentifier: String?, typeIdentifier: StrokeLineSchemaTypeIdentifier?, version: String?, width: Double?) {
        self.color = color
        self.pattern = pattern
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.width = width
    }
}

// MARK: StrokeLineSchema convenience initializers and mutators

public extension StrokeLineSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StrokeLineSchema.self, from: data)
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
        color: ColorSchema?? = nil,
        pattern: StrokeLinePatternSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: StrokeLineSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        width: Double?? = nil
    ) -> StrokeLineSchema {
        return StrokeLineSchema(
            color: color ?? self.color,
            pattern: pattern ?? self.pattern,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            width: width ?? self.width
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
