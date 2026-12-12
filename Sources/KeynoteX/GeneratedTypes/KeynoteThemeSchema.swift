import Foundation

/// The Keynote theme a presentation is based on.
///
/// A theme provides the presentation's default slide layouts, styles, and background. It's
/// chosen by its `name`, as shown in Keynote, and `slide_layouts` can replace the layouts it
/// provides.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/KeynoteTheme for full
/// documentation.
///
/// The theme that supplies the presentation's slide layouts, styles, and backgrounds. If
/// it's absent, the default is Keynote's White theme.
// MARK: - KeynoteThemeSchema
public struct KeynoteThemeSchema: Codable, Hashable, Equatable, Sendable {
    /// The locale of the theme name given in `name`. If it's absent, the system locale is used.
    /// The value is a BCP 47 language identifier, such as `en_US` or `en-u-nu-thai-ca-buddhist`,
    /// or an ICU-style identifier, such as `en@calendar=buddhist;numbers=thai`.
    public var locale: String?
    /// The name of the theme to base the presentation on, as shown in Keynote's theme chooser
    /// (for example, `White` or `Gradient`). Because the name is localized, pair it with
    /// `locale`. Themes in My Themes are matched before built-in ones, and a name that matches
    /// nothing, like an absent name, falls back to the White theme. When Keynote exports a
    /// presentation whose custom theme isn't in My Themes, it writes `White` here, so the
    /// presentation opens in the White theme even where that theme is available.
    public var name: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The slide layouts to use in place of the ones the theme provides. If it's present, the
    /// list replaces the theme's own layouts entirely and must contain at least one entry. Each
    /// entry's `name` must be unique within the theme, because a slide selects its layout by
    /// identifier or name. If it's absent, it defaults to the theme's layouts. Validation:
    /// minimum `1` item.
    public var slideLayouts: [SlideLayoutSchema]?
    public let typeIdentifier: KeynoteThemeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case locale = "locale"
        case name = "name"
        case presetIdentifier = "preset_identifier"
        case slideLayouts = "slide_layouts"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(locale: String?, name: String?, presetIdentifier: String?, slideLayouts: [SlideLayoutSchema]?, typeIdentifier: KeynoteThemeSchemaTypeIdentifier?, version: String?) {
        self.locale = locale
        self.name = name
        self.presetIdentifier = presetIdentifier
        self.slideLayouts = slideLayouts
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: KeynoteThemeSchema convenience initializers and mutators

public extension KeynoteThemeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(KeynoteThemeSchema.self, from: data)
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
        locale: String?? = nil,
        name: String?? = nil,
        presetIdentifier: String?? = nil,
        slideLayouts: [SlideLayoutSchema]?? = nil,
        typeIdentifier: KeynoteThemeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> KeynoteThemeSchema {
        return KeynoteThemeSchema(
            locale: locale ?? self.locale,
            name: name ?? self.name,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            slideLayouts: slideLayouts ?? self.slideLayouts,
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
