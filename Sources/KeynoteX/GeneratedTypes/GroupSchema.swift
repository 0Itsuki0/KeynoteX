import Foundation

/// An ordered set of objects that behave as one when selected, moved, or transformed.
///
/// The group's position and size are those of the smallest rectangle enclosing its children,
/// so the reader uses only the rotation and flip from its `geometry`.
///
/// This type includes the properties of `CanvasObject`, `CaptionOwning`, and
/// `PlaceableTitleOwning`, as does every other type that adopts them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Group for full
/// documentation.
// MARK: - GroupSchema
public struct GroupSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the group's width-to-height ratio is locked when the group is resized. The lock
    /// doesn't constrain the `geometry` property. The default is `true`, and a group behaves as
    /// locked regardless of this value if any object inside it has a locked aspect ratio.
    public var aspectRatioLocked: Bool?
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The objects in this group, in order from rearmost to frontmost; at least one is required.
    /// A child that can't be read is dropped and its siblings are kept. A group with a single
    /// child is written back as that single object, and a group with no valid children is
    /// skipped. On a slide or slide layout, a group that's left with a single child when it's
    /// read is ungrouped too, along with every group that contains it. A group removed this way,
    /// on writing or on reading, loses its own `title`, `caption`, `description`, and
    /// `aspect_ratio_locked`. Validation: minimum `1` item.
    public var children: [CanvasObjectSchema]
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public var typeIdentifier: GroupSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case caption = "caption"
        case children = "children"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case presetIdentifier = "preset_identifier"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, caption: LabelSchema?, children: [CanvasObjectSchema], description: String?, geometry: GeometrySchema?, identifier: String?, presetIdentifier: String?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: GroupSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.caption = caption
        self.children = children
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.presetIdentifier = presetIdentifier
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GroupSchema convenience initializers and mutators

public extension GroupSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GroupSchema.self, from: data)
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
        children: [CanvasObjectSchema]? = nil,
        description: String?? = nil,
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        presetIdentifier: String?? = nil,
        title: LabelSchema?? = nil,
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: GroupSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GroupSchema {
        return GroupSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            caption: caption ?? self.caption,
            children: children ?? self.children,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
