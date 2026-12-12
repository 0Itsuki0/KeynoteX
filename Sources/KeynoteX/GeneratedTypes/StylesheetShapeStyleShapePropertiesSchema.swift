import Foundation

/// The properties that make up the style. When a `preset_identifier` is present, the entry
/// is only a reference and carries no property values; otherwise, this is the style's
/// complete set of resolved properties.
///
/// The appearance that a shape style applies.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet.ShapeStyle.ShapeProperties
/// for full documentation.
// MARK: - StylesheetShapeStyleShapePropertiesSchema
public struct StylesheetShapeStyleShapePropertiesSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var fill: CharacterFillClass?
    public var head: LineEndSchema?
    /// A set of properties defining how text is laid out inside the shape: padding, columns, and
    /// vertical alignment. It's absent when the style sets none of these.
    @Indirect public var layoutProperties: LayoutPropertiesSchema?
    public var opacity: Double?
    /// A set of properties that define the default paragraph formatting for text inside the
    /// shape. It's absent when the style carries no default.
    @Indirect public var paragraphProperties: ParagraphPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    @Indirect public var reflection: ReflectionSchema?
    public var shadow: Shadow?
    public var stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?
    public var tail: LineEndSchema?
    public let typeIdentifier: StylesheetShapeStyleShapePropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case fill = "fill"
        case head = "head"
        case layoutProperties = "layout_properties"
        case opacity = "opacity"
        case paragraphProperties = "paragraph_properties"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case shadow = "shadow"
        case stroke = "stroke"
        case tail = "tail"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(fill: CharacterFillClass?, head: LineEndSchema?, layoutProperties: LayoutPropertiesSchema?, opacity: Double?, paragraphProperties: ParagraphPropertiesSchema?, presetIdentifier: String?, reflection: ReflectionSchema?, shadow: Shadow?, stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?, tail: LineEndSchema?, typeIdentifier: StylesheetShapeStyleShapePropertiesSchemaTypeIdentifier?, version: String?) {
        self.fill = fill
        self.head = head
        self.layoutProperties = layoutProperties
        self.opacity = opacity
        self.paragraphProperties = paragraphProperties
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.shadow = shadow
        self.stroke = stroke
        self.tail = tail
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetShapeStyleShapePropertiesSchema convenience initializers and mutators

public extension StylesheetShapeStyleShapePropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetShapeStyleShapePropertiesSchema.self, from: data)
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
        fill: CharacterFillClass?? = nil,
        head: LineEndSchema?? = nil,
        layoutProperties: LayoutPropertiesSchema?? = nil,
        opacity: Double?? = nil,
        paragraphProperties: ParagraphPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        shadow: Shadow?? = nil,
        stroke: StylesheetMediaStyleMediaPropertiesSchemaStroke?? = nil,
        tail: LineEndSchema?? = nil,
        typeIdentifier: StylesheetShapeStyleShapePropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetShapeStyleShapePropertiesSchema {
        return StylesheetShapeStyleShapePropertiesSchema(
            fill: fill ?? self.fill,
            head: head ?? self.head,
            layoutProperties: layoutProperties ?? self.layoutProperties,
            opacity: opacity ?? self.opacity,
            paragraphProperties: paragraphProperties ?? self.paragraphProperties,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
            tail: tail ?? self.tail,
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
