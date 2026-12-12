import Foundation

/// A document's root object, which describes one Keynote presentation.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Presentation for full
/// documentation.
// MARK: - PresentationSchema
public struct PresentationSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The size of every slide in the presentation, in points. If it's absent, a reader must
    /// supply the size, for example, from the theme, or reject the document.
    @Indirect public var slideSize: SizeSchema?
    /// The presentation's slides, in presentation order. Grouping in the slide navigator is
    /// expressed by each slide's `Slide.depth` rather than by nesting arrays. Validation:
    /// minimum `1` item.
    public var slides: [SlideSchema]
    /// The presentation's named styles: character, paragraph, list, line, shape, text box,
    /// image, movie, and table styles. The presentation's objects and text can refer to these by
    /// their preset identifier. If this value is absent, Keynote uses the theme's styles.
    @Indirect public var stylesheet: StylesheetSchema?
    /// The theme that supplies the presentation's slide layouts, styles, and backgrounds. If
    /// it's absent, the default is Keynote's White theme.
    @Indirect public var theme: KeynoteThemeSchema?
    public let typeIdentifier: PresentationSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case slideSize = "slide_size"
        case slides = "slides"
        case stylesheet = "stylesheet"
        case theme = "theme"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, slideSize: SizeSchema?, slides: [SlideSchema], stylesheet: StylesheetSchema?, theme: KeynoteThemeSchema?, typeIdentifier: PresentationSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.slideSize = slideSize
        self.slides = slides
        self.stylesheet = stylesheet
        self.theme = theme
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: PresentationSchema convenience initializers and mutators

public extension PresentationSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PresentationSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        slideSize: SizeSchema?? = nil,
        slides: [SlideSchema]? = nil,
        stylesheet: StylesheetSchema?? = nil,
        theme: KeynoteThemeSchema?? = nil,
        typeIdentifier: PresentationSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> PresentationSchema {
        return PresentationSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            slideSize: slideSize ?? self.slideSize,
            slides: slides ?? self.slides,
            stylesheet: stylesheet ?? self.stylesheet,
            theme: theme ?? self.theme,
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
