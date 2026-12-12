import Foundation

/// A movie or animated image defined by a resource with optional styling.
///
/// When `geometry` is omitted, the object takes the resource's natural size, falling back to
/// 640 × 480 points when the reader cannot measure that size. Placed inline in the text of a
/// text box or shape, an unplayable movie removes that whole text box or shape, including
/// all of its text; in a slide's presenter notes, it stops the document from loading.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and
/// `PlaceableTitleOwning`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Movie for full
/// documentation.
// MARK: - MovieSchema
public struct MovieSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the movie's width-to-height ratio is locked when the movie is resized. The lock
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
    /// The opacity value of the movie, in the range `0` to `1`.
    public var opacity: Double?
    /// Playback settings for the movie, such as volume, start and end trim times, looping, and
    /// whether playback continues across slides.
    @Indirect public var playbackOptions: PlaybackOptionsSchema
    /// The resource containing the data for the movie's poster image. The poster image is shown
    /// when the movie isn't playing; this resource is used only as a fallback when a poster
    /// image can't be generated from `poster_time`.
    @Indirect public var posterImage: ResourceSchema?
    /// A time, limited to the movie's duration, used to determine which frame of the movie is
    /// shown when the movie isn't playing. The default is 0, the first frame, which is also used
    /// for a negative or otherwise unusable time.
    @Indirect public var posterTime: DurationSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The reflection shown for the movie.
    @Indirect public var reflection: ReflectionSchema?
    /// The resource containing the movie's data. The resource must decode to a multi-frame
    /// animated image or to a movie with a video track, playable on the device where the file is
    /// imported; if not, the object is skipped.
    @Indirect public var resource: ResourceSchema
    public var shadow: Shadow?
    /// The border stroke drawn around the movie. The default is no border.
    public var stroke: StrokeSchema?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public let typeIdentifier: MovieSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case opacity = "opacity"
        case playbackOptions = "playback_options"
        case posterImage = "poster_image"
        case posterTime = "poster_time"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case resource = "resource"
        case shadow = "shadow"
        case stroke = "stroke"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, description: String?, geometry: GeometrySchema?, identifier: String?, opacity: Double?, playbackOptions: PlaybackOptionsSchema, posterImage: ResourceSchema?, posterTime: DurationSchema?, presetIdentifier: String?, reflection: ReflectionSchema?, resource: ResourceSchema, shadow: Shadow?, stroke: StrokeSchema?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: MovieSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.opacity = opacity
        self.playbackOptions = playbackOptions
        self.posterImage = posterImage
        self.posterTime = posterTime
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.resource = resource
        self.shadow = shadow
        self.stroke = stroke
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: MovieSchema convenience initializers and mutators

public extension MovieSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(MovieSchema.self, from: data)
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
        opacity: Double?? = nil,
        playbackOptions: PlaybackOptionsSchema? = nil,
        posterImage: ResourceSchema?? = nil,
        posterTime: DurationSchema?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        resource: ResourceSchema? = nil,
        shadow: Shadow?? = nil,
        stroke: StrokeSchema?? = nil,
        title: LabelSchema?? = nil,
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: MovieSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> MovieSchema {
        return MovieSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            opacity: opacity ?? self.opacity,
            playbackOptions: playbackOptions ?? self.playbackOptions,
            posterImage: posterImage ?? self.posterImage,
            posterTime: posterTime ?? self.posterTime,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            resource: resource ?? self.resource,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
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
