import Foundation

/// A slide layout in a Keynote theme.
///
/// It provides the default arrangement of placeholders, styles, and background for the
/// slides that refer to it by identifier or name.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/SlideLayout for full
/// documentation.
// MARK: - SlideLayoutSchema
public struct SlideLayoutSchema: Codable, Hashable, Equatable, Sendable {
    /// The layout's background. Slides based on this layout inherit it unless they specify their
    /// own background. A background that can't be read (for example, a background image that is
    /// missing or isn't a valid image) removes the whole layout, including everything on it, and
    /// a warning is reported; slides that would have used the layout are given a different one
    /// (see `Slide.layout`).
    @Indirect public var background: SlideBackgroundSchema?
    /// The objects on the layout, ordered back to front (the first one is farthest back).
    public var contents: [SlideObjectSchema]?
    /// The layout's identifier, which `Slide.layout` is matched against before `name`. Keynote
    /// writes a UUID string here, but any string is accepted. Keep it unique within the theme,
    /// since two layouts sharing one can't be told apart.
    public var identifier: String?
    /// The name of the layout as shown in Keynote's layout list, such as `Title & Subtitle`.
    /// It's matched by `Slide.layout` when no identifier matches. Keep it unique within the
    /// theme, since duplicate names can't be differentiated.
    public var name: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether slides using this layout let their own objects layer with the layout's objects
    /// (`true`), or always show their objects in front of every layout object (`false`). When
    /// `false`, all layout objects are drawn behind all slide objects regardless of `contents`
    /// order.
    public var slideObjectsLayerWithLayout: Bool?
    public let typeIdentifier: SlideLayoutSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of `SlideLayout` is 1.1.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case background = "background"
        case contents = "contents"
        case identifier = "identifier"
        case name = "name"
        case presetIdentifier = "preset_identifier"
        case slideObjectsLayerWithLayout = "slide_objects_layer_with_layout"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(background: SlideBackgroundSchema?, contents: [SlideObjectSchema]?, identifier: String?, name: String, presetIdentifier: String?, slideObjectsLayerWithLayout: Bool?, typeIdentifier: SlideLayoutSchemaTypeIdentifier?, version: String?) {
        self.background = background
        self.contents = contents
        self.identifier = identifier
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.slideObjectsLayerWithLayout = slideObjectsLayerWithLayout
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: SlideLayoutSchema convenience initializers and mutators

public extension SlideLayoutSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideLayoutSchema.self, from: data)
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
        background: SlideBackgroundSchema?? = nil,
        contents: [SlideObjectSchema]?? = nil,
        identifier: String?? = nil,
        name: String? = nil,
        presetIdentifier: String?? = nil,
        slideObjectsLayerWithLayout: Bool?? = nil,
        typeIdentifier: SlideLayoutSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> SlideLayoutSchema {
        return SlideLayoutSchema(
            background: background ?? self.background,
            contents: contents ?? self.contents,
            identifier: identifier ?? self.identifier,
            name: name ?? self.name,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            slideObjectsLayerWithLayout: slideObjectsLayerWithLayout ?? self.slideObjectsLayerWithLayout,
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
