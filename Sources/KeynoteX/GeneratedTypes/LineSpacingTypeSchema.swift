import Foundation

/// The line spacing rule and amount for the paragraph.
///
/// The spacing between lines of text.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/LineSpacingType for
/// full documentation.
// MARK: - LineSpacingTypeSchema
public struct LineSpacingTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// The kind of line spacing, which sets how `value` is interpreted: `relative` treats it as
    /// a multiple of the natural line height; `minimum`, `exact`, and `maximum` treat it as a
    /// line height in points; and `between` treats it as extra space added between lines. The
    /// default is `relative`.
    public var kind: LineSpacingTypeLineSpacingKindTypeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: LineSpacingTypeSchemaTypeIdentifier?
    /// The amount of line spacing, interpreted according to `kind`: a multiplier for `relative`
    /// (1.0 is single-spaced, 2.0 double-spaced), otherwise a measurement in points. A negative
    /// value is meaningful only for `between`, where it tightens the space between lines.
    public var value: Double
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case kind = "kind"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case value = "value"
        case version = "version"
    }

    public init(kind: LineSpacingTypeLineSpacingKindTypeSchema?, presetIdentifier: String?, typeIdentifier: LineSpacingTypeSchemaTypeIdentifier?, value: Double, version: String?) {
        self.kind = kind
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.value = value
        self.version = version
    }
}

// MARK: LineSpacingTypeSchema convenience initializers and mutators

public extension LineSpacingTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(LineSpacingTypeSchema.self, from: data)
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
        kind: LineSpacingTypeLineSpacingKindTypeSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: LineSpacingTypeSchemaTypeIdentifier?? = nil,
        value: Double? = nil,
        version: String?? = nil
    ) -> LineSpacingTypeSchema {
        return LineSpacingTypeSchema(
            kind: kind ?? self.kind,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            value: value ?? self.value,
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
