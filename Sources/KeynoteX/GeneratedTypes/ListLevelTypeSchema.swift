import Foundation

/// The list definition for each nesting level, with index `0` the top level. At most 9
/// levels are used: any beyond the ninth are ignored, and if fewer are supplied, the last
/// one is repeated for the remaining levels.
///
/// One nesting level of a list style.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListLevelType for full
/// documentation.
// MARK: - ListLevelTypeSchema
public struct ListLevelTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// The kind of bullet or number shown at this level.
    public var label: ListLabelTypeSchema
    /// The indent, in points, from the paragraph's leading edge to the list label for this
    /// level. Validation: minimum value `0`.
    public var labelIndent: Double
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The additional indent from the list label to the paragraph text for this level, as a
    /// multiple of the paragraph's font size rather than in points. Validation: minimum value
    /// `0`.
    public var textIndent: Double
    public var typeIdentifier: ListLevelTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case label = "label"
        case labelIndent = "label_indent"
        case presetIdentifier = "preset_identifier"
        case textIndent = "text_indent"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(label: ListLabelTypeSchema, labelIndent: Double, presetIdentifier: String?, textIndent: Double, typeIdentifier: ListLevelTypeSchemaTypeIdentifier?, version: String?) {
        self.label = label
        self.labelIndent = labelIndent
        self.presetIdentifier = presetIdentifier
        self.textIndent = textIndent
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ListLevelTypeSchema convenience initializers and mutators

public extension ListLevelTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListLevelTypeSchema.self, from: data)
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
        label: ListLabelTypeSchema? = nil,
        labelIndent: Double? = nil,
        presetIdentifier: String?? = nil,
        textIndent: Double? = nil,
        typeIdentifier: ListLevelTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ListLevelTypeSchema {
        return ListLevelTypeSchema(
            label: label ?? self.label,
            labelIndent: labelIndent ?? self.labelIndent,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            textIndent: textIndent ?? self.textIndent,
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
