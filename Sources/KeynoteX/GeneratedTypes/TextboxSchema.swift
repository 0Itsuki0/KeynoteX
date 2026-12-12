import Foundation

/// A container for text that someone places directly on a slide or slide layout.
///
/// It takes its typography and background from the text-box presets rather than the shape
/// presets. A `shape` can hold text too.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and
/// `PlaceableTitleOwning`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Textbox for full
/// documentation.
// MARK: - TextboxSchema
public struct TextboxSchema: Codable, Hashable, Equatable, Sendable {
    /// A Boolean value that indicates whether the object's width-to-height ratio is locked when
    /// the object resizes. The lock doesn't constrain the `geometry` property. If this property
    /// is absent, images, movies, and groups default to `true`, and other objects to `false`.
    public var aspectRatioLocked: Bool?
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The fill inside the text box. If absent, the fill from the text box's preset style is
    /// used.
    @Indirect public var fill: FillSchema?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// Layout overrides, such as insets and columns, for the text box's text.
    @Indirect public var layoutProperties: LayoutPropertiesSchema?
    /// The text box's opacity, in the range `0` to `1`.
    public var opacity: Double?
    /// Paragraph-level style, such as alignment and spacing, for the text box's text.
    @Indirect public var paragraphProperties: ParagraphPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The reflection shown for the text box.
    @Indirect public var reflection: ReflectionSchema?
    public var shadow: Shadow?
    /// The border around the text box's shape.
    public var stroke: StrokeSchema?
    /// The text in the text box.
    @Indirect public var text: TextSchema?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public let typeIdentifier: TextboxSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case description = "description"
        case fill = "fill"
        case geometry = "geometry"
        case identifier = "identifier"
        case layoutProperties = "layout_properties"
        case opacity = "opacity"
        case paragraphProperties = "paragraph_properties"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case shadow = "shadow"
        case stroke = "stroke"
        case text = "text"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, description: String?, fill: FillSchema?, geometry: GeometrySchema?, identifier: String?, layoutProperties: LayoutPropertiesSchema?, opacity: Double?, paragraphProperties: ParagraphPropertiesSchema?, presetIdentifier: String?, reflection: ReflectionSchema?, shadow: Shadow?, stroke: StrokeSchema?, text: TextSchema?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: TextboxSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.description = description
        self.fill = fill
        self.geometry = geometry
        self.identifier = identifier
        self.layoutProperties = layoutProperties
        self.opacity = opacity
        self.paragraphProperties = paragraphProperties
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.shadow = shadow
        self.stroke = stroke
        self.text = text
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TextboxSchema convenience initializers and mutators

public extension TextboxSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TextboxSchema.self, from: data)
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
        aspectRatioLocked: Bool?? = nil,
        caption: LabelSchema?? = nil,
        description: String?? = nil,
        fill: FillSchema?? = nil,
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        layoutProperties: LayoutPropertiesSchema?? = nil,
        opacity: Double?? = nil,
        paragraphProperties: ParagraphPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        shadow: Shadow?? = nil,
        stroke: StrokeSchema?? = nil,
        text: TextSchema?? = nil,
        title: LabelSchema?? = nil,
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: TextboxSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TextboxSchema {
        return TextboxSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            description: description ?? self.description,
            fill: fill ?? self.fill,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            layoutProperties: layoutProperties ?? self.layoutProperties,
            opacity: opacity ?? self.opacity,
            paragraphProperties: paragraphProperties ?? self.paragraphProperties,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
            text: text ?? self.text,
            title: title ?? self.title,
            titleIsPositionedOnTop: titleIsPositionedOnTop ?? self.titleIsPositionedOnTop,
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
