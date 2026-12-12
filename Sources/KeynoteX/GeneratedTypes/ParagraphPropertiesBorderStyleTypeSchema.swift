import Foundation

/// The paragraph's border or rule style.
///
/// The style of a paragraph's borders or rules.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ParagraphProperties.BorderStyleType
/// for full documentation.
// MARK: - ParagraphPropertiesBorderStyleTypeSchema
public struct ParagraphPropertiesBorderStyleTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the paragraph has a bottom rule or border.
    public var after: Bool?
    /// Whether the paragraph has a border on every side.
    public var allBorders: Bool?
    /// Whether the paragraph has a top rule or border.
    public var before: Bool?
    /// Whether the paragraph has a leading rule or border (left for left-to-right paragraphs,
    /// right for right-to-left paragraphs).
    public var leading: Bool?
    /// Whether the paragraph has no border or rule lines. It takes precedence over `all_borders`
    /// and over the individual `before`, `after`, `leading`, and `trailing` flags. Only `true`
    /// has an effect: with none of the six flags `true`, border positions are inherited from the
    /// paragraph style rather than cleared.
    public var noBorders: Bool?
    @Indirect public var offset: OffsetSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var rounded: Bool?
    public var stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?
    /// Whether the paragraph has a trailing rule or border (right for left-to-right paragraphs,
    /// left for right-to-left paragraphs).
    public var trailing: Bool?
    public let typeIdentifier: ParagraphPropertiesBorderStyleTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var width: Double?

    public enum CodingKeys: String, CodingKey {
        case after = "after"
        case allBorders = "all_borders"
        case before = "before"
        case leading = "leading"
        case noBorders = "no_borders"
        case offset = "offset"
        case presetIdentifier = "preset_identifier"
        case rounded = "rounded"
        case stroke = "stroke"
        case trailing = "trailing"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case width = "width"
    }

    public init(after: Bool?, allBorders: Bool?, before: Bool?, leading: Bool?, noBorders: Bool?, offset: OffsetSchema?, presetIdentifier: String?, rounded: Bool?, stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?, trailing: Bool?, typeIdentifier: ParagraphPropertiesBorderStyleTypeSchemaTypeIdentifier?, version: String?, width: Double?) {
        self.after = after
        self.allBorders = allBorders
        self.before = before
        self.leading = leading
        self.noBorders = noBorders
        self.offset = offset
        self.presetIdentifier = presetIdentifier
        self.rounded = rounded
        self.stroke = stroke
        self.trailing = trailing
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.width = width
    }
}

// MARK: ParagraphPropertiesBorderStyleTypeSchema convenience initializers and mutators

public extension ParagraphPropertiesBorderStyleTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ParagraphPropertiesBorderStyleTypeSchema.self, from: data)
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
        after: Bool?? = nil,
        allBorders: Bool?? = nil,
        before: Bool?? = nil,
        leading: Bool?? = nil,
        noBorders: Bool?? = nil,
        offset: OffsetSchema?? = nil,
        presetIdentifier: String?? = nil,
        rounded: Bool?? = nil,
        stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?? = nil,
        trailing: Bool?? = nil,
        typeIdentifier: ParagraphPropertiesBorderStyleTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        width: Double?? = nil
    ) -> ParagraphPropertiesBorderStyleTypeSchema {
        return ParagraphPropertiesBorderStyleTypeSchema(
            after: after ?? self.after,
            allBorders: allBorders ?? self.allBorders,
            before: before ?? self.before,
            leading: leading ?? self.leading,
            noBorders: noBorders ?? self.noBorders,
            offset: offset ?? self.offset,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rounded: rounded ?? self.rounded,
            stroke: stroke ?? self.stroke,
            trailing: trailing ?? self.trailing,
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
