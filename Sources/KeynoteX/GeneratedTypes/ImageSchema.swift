import Foundation

/// A picture defined by a resource with optional styling.
///
/// When `geometry` is absent, the reader places the image at the natural size of `resource`.
/// When Keynote exports a presentation, it writes an object the format has no type for as an
/// image. A 3D object, a drawing, an image gallery, a web video, a live video, or a comment
/// on a slide becomes a picture of the object as it appears, with its rotation, flip, title,
/// and caption drawn in, so the image has no `title` or `caption`, and its `geometry` is an
/// unrotated rectangle enclosing the whole picture, including any shadow or reflection.
/// Keynote also writes such an image without a `description`, so the object's accessibility
/// description is lost. A comment appears in its image only if comments are shown when
/// someone exports the presentation; otherwise the image is empty.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and
/// `PlaceableTitleOwning`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Image for full
/// documentation.
// MARK: - ImageSchema
public struct ImageSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the image's width-to-height ratio is locked when the image is resized. The lock
    /// doesn't constrain the `geometry` property. The default is `true`.
    public var aspectRatioLocked: Bool?
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// A cropping path applied to the image before it's shown, removing the image's background.
    @Indirect public var instantAlphaPath: ImageInstantAlphaPathSchema?
    /// Whether this image is a media placeholder, meant to be replaced with another image. When
    /// `false`, `was_media_replaced` is ignored and treated as `false`.
    public var isPlaceholder: Bool?
    /// A cropping mask that is applied to the image before it's shown. The mask's `geometry` is
    /// the visible frame, while the image's own `geometry` places the image resource.
    /// Decorations are shown relative to the intersection of the mask and the image. If absent,
    /// the image isn't cropped.
    @Indirect public var mask: ImageMaskSchema?
    /// The image's opacity, in the range `0` to `1`.
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The reflection shown for the image.
    @Indirect public var reflection: ReflectionSchema?
    /// The resource containing the image's data. The resource data must decode to a single-frame
    /// image; use `Movie` for multi-frame images. A multi-frame animated image, such as an
    /// animated GIF, is rejected and the object is dropped. When Keynote writes an image changed
    /// with Adjust Image, the resource holds the image with those changes applied, not the
    /// original.
    @Indirect public var resource: ResourceSchema
    public var shadow: Shadow?
    /// A border stroke drawn around the image. Defaults to no border.
    public var stroke: StrokeSchema?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public var typeIdentifier: ImageSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// If this image is a placeholder, whether the resource in it was replaced.
    public var wasMediaReplaced: Bool?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case instantAlphaPath = "instant_alpha_path"
        case isPlaceholder = "is_placeholder"
        case mask = "mask"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case resource = "resource"
        case shadow = "shadow"
        case stroke = "stroke"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case wasMediaReplaced = "was_media_replaced"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, description: String?, geometry: GeometrySchema?, identifier: String?, instantAlphaPath: ImageInstantAlphaPathSchema?, isPlaceholder: Bool?, mask: ImageMaskSchema?, opacity: Double?, presetIdentifier: String?, reflection: ReflectionSchema?, resource: ResourceSchema, shadow: Shadow?, stroke: StrokeSchema?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: ImageSchemaTypeIdentifier?, version: String?, wasMediaReplaced: Bool?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.instantAlphaPath = instantAlphaPath
        self.isPlaceholder = isPlaceholder
        self.mask = mask
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.resource = resource
        self.shadow = shadow
        self.stroke = stroke
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.wasMediaReplaced = wasMediaReplaced
    }
}

// MARK: ImageSchema convenience initializers and mutators

public extension ImageSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ImageSchema.self, from: data)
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
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        instantAlphaPath: ImageInstantAlphaPathSchema?? = nil,
        isPlaceholder: Bool?? = nil,
        mask: ImageMaskSchema?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        resource: ResourceSchema? = nil,
        shadow: Shadow?? = nil,
        stroke: StrokeSchema?? = nil,
        title: LabelSchema?? = nil,
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: ImageSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        wasMediaReplaced: Bool?? = nil
    ) -> ImageSchema {
        return ImageSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            instantAlphaPath: instantAlphaPath ?? self.instantAlphaPath,
            isPlaceholder: isPlaceholder ?? self.isPlaceholder,
            mask: mask ?? self.mask,
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            resource: resource ?? self.resource,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
            title: title ?? self.title,
            titleIsPositionedOnTop: titleIsPositionedOnTop ?? self.titleIsPositionedOnTop,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            wasMediaReplaced: wasMediaReplaced ?? self.wasMediaReplaced
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
