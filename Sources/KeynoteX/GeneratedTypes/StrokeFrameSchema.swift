import Foundation

/// A picture frame drawn around an object as its border.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stroke.Frame for full
/// documentation.
// MARK: - StrokeFrameSchema
public struct StrokeFrameSchema: Codable, Hashable, Equatable, Sendable {
    /// The name of the picture frame.
    public var name: StrokeFrameNameSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The scale applied to the picture frame artwork, as a percentage, in the range `10` to
    /// `100`. Some picture frames have an effective minimum higher than 10%, and a smaller value
    /// is raised to that minimum. Validation: minimum value `10`, maximum value `100`.
    public var scalePercent: Double?
    public var typeIdentifier: StrokeFrameSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case name = "name"
        case presetIdentifier = "preset_identifier"
        case scalePercent = "scale_percent"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(name: StrokeFrameNameSchema, presetIdentifier: String?, scalePercent: Double?, typeIdentifier: StrokeFrameSchemaTypeIdentifier?, version: String?) {
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.scalePercent = scalePercent
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StrokeFrameSchema convenience initializers and mutators

public extension StrokeFrameSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StrokeFrameSchema.self, from: data)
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
        name: StrokeFrameNameSchema? = nil,
        presetIdentifier: String?? = nil,
        scalePercent: Double?? = nil,
        typeIdentifier: StrokeFrameSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StrokeFrameSchema {
        return StrokeFrameSchema(
            name: name ?? self.name,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            scalePercent: scalePercent ?? self.scalePercent,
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
