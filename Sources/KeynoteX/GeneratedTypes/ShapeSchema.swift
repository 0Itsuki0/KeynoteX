import Foundation

/// A path with a fill and a stroke.
///
/// When `geometry` is absent, the geometry defaults to the smallest rectangle that encloses
/// the path. Shapes can have an open or a closed path; a path is _open_ when it has a single
/// subpath, no `closepath` command, and ends that don't meet. Open shapes can have
/// endpoints, `head` and `tail`. Keynote reads a `path` that is a single, straight, open
/// segment as a line and takes its styling from the line presets. A shape with either
/// `Geometry.width_valid` or `Geometry.height_valid` set to `false` becomes an auto-sizing
/// text box. Paths that aren't straight lines can contain text that appears inside the
/// shape.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and
/// `PlaceableTitleOwning`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Shape for full
/// documentation.
// MARK: - ShapeSchema
public struct ShapeSchema: Codable, Hashable, Equatable, Sendable {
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
    /// The fill of the shape's interior. If absent, it uses the the fill from the shape's preset
    /// style.
    @Indirect public var fill: FillSchema?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// The head end of the shape, which is a line-end decoration, such as an arrowhead, at the
    /// last point of the shape's `path`. Keynote only displays it for an open path. The default
    /// is `none`.
    public var head: LineEndSchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// Layout overrides, such as insets and columns, for the shape's text.
    @Indirect public var layoutProperties: LayoutPropertiesSchema?
    /// The shape's opacity, in the range `0` to `1`.
    public var opacity: Double?
    /// Paragraph-level style, such as alignment and spacing, for the shape's text.
    @Indirect public var paragraphProperties: ParagraphPropertiesSchema?
    /// The path that forms the shape's outline. Either this value or `geometry` must be present.
    /// If absent, Keynote assume this shape to be a rectangle the same size as `geometry`.
    @Indirect public var path: PathSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The reflection for the shape.
    @Indirect public var reflection: ReflectionSchema?
    public var shadow: Shadow?
    /// The stroke that appears along the shape's path.
    public var stroke: StrokeSchema?
    /// The tail end of the shape, which is a line-end decoration, such as an arrowhead, at the
    /// first point of the shape's `path`. Keynote only display it for an open path. The default
    /// is `none`.
    public var tail: LineEndSchema?
    /// The text inside the shape.
    @Indirect public var text: TextSchema?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public var typeIdentifier: ShapeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case description = "description"
        case fill = "fill"
        case geometry = "geometry"
        case head = "head"
        case identifier = "identifier"
        case layoutProperties = "layout_properties"
        case opacity = "opacity"
        case paragraphProperties = "paragraph_properties"
        case path = "path"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case shadow = "shadow"
        case stroke = "stroke"
        case tail = "tail"
        case text = "text"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, description: String?, fill: FillSchema?, geometry: GeometrySchema?, head: LineEndSchema?, identifier: String?, layoutProperties: LayoutPropertiesSchema?, opacity: Double?, paragraphProperties: ParagraphPropertiesSchema?, path: PathSchema?, presetIdentifier: String?, reflection: ReflectionSchema?, shadow: Shadow?, stroke: StrokeSchema?, tail: LineEndSchema?, text: TextSchema?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: ShapeSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.description = description
        self.fill = fill
        self.geometry = geometry
        self.head = head
        self.identifier = identifier
        self.layoutProperties = layoutProperties
        self.opacity = opacity
        self.paragraphProperties = paragraphProperties
        self.path = path
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.shadow = shadow
        self.stroke = stroke
        self.tail = tail
        self.text = text
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ShapeSchema convenience initializers and mutators

public extension ShapeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ShapeSchema.self, from: data)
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
        head: LineEndSchema?? = nil,
        identifier: String?? = nil,
        layoutProperties: LayoutPropertiesSchema?? = nil,
        opacity: Double?? = nil,
        paragraphProperties: ParagraphPropertiesSchema?? = nil,
        path: PathSchema?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        shadow: Shadow?? = nil,
        stroke: StrokeSchema?? = nil,
        tail: LineEndSchema?? = nil,
        text: TextSchema?? = nil,
        title: LabelSchema?? = nil,
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: ShapeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ShapeSchema {
        return ShapeSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            description: description ?? self.description,
            fill: fill ?? self.fill,
            geometry: geometry ?? self.geometry,
            head: head ?? self.head,
            identifier: identifier ?? self.identifier,
            layoutProperties: layoutProperties ?? self.layoutProperties,
            opacity: opacity ?? self.opacity,
            paragraphProperties: paragraphProperties ?? self.paragraphProperties,
            path: path ?? self.path,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
            tail: tail ?? self.tail,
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
