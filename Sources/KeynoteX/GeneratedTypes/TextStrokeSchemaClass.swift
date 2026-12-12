import Foundation

/// A stroke, described by `Stroke`. Use `none` instead to specify no stroke at all.
// MARK: - TextStrokeSchemaClass
public struct TextStrokeSchemaClass: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var stroke: StrokeSchema
    public let typeIdentifier: TextStrokeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case stroke = "stroke"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, stroke: StrokeSchema, typeIdentifier: TextStrokeSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.stroke = stroke
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TextStrokeSchemaClass convenience initializers and mutators

public extension TextStrokeSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TextStrokeSchemaClass.self, from: data)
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
        stroke: StrokeSchema? = nil,
        typeIdentifier: TextStrokeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TextStrokeSchemaClass {
        return TextStrokeSchemaClass(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            stroke: stroke ?? self.stroke,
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
