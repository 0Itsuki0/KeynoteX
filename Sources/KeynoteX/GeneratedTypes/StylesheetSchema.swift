import Foundation

/// The presentation's named styles: character, paragraph, list, line, shape, text box,
/// image, movie, and table styles. The presentation's objects and text can refer to these by
/// their preset identifier. If this value is absent, Keynote uses the theme's styles.
///
/// A collection of styles to use as presets for various objects in a document.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stylesheet for full
/// documentation.
// MARK: - StylesheetSchema
public struct StylesheetSchema: Codable, Hashable, Equatable, Sendable {
    /// The preset character styles that you can apply to a range of text. If you omit this
    /// property, it defaults to the document's built-in character styles.
    public var characterStyles: [StylesheetCharacterStyleSchema]?
    /// The preset styles that you can apply to images. If you omit this property, it defaults to
    /// the document's built-in image styles.
    public var imageStyles: [StylesheetMediaStyleSchema]?
    /// The preset styles that you can apply to lines and connection lines. If you omit this
    /// property, it defaults to the document's built-in line styles.
    public var lineStyles: [StylesheetShapeStyleSchema]?
    /// The preset list styles, which control bullets and numbering. If you omit this property,
    /// it defaults to the document's built-in list styles.
    public var listStyles: [StylesheetListStyleSchema]?
    /// The preset styles that you can apply to movies. If you omit this property, it defaults to
    /// the document's built-in movie styles.
    public var movieStyles: [StylesheetMediaStyleSchema]?
    /// The preset paragraph styles that you can apply to whole paragraphs. If you omit this
    /// property, it defaults to the document's built-in paragraph styles.
    public var paragraphStyles: [StylesheetParagraphStyleSchema]?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The preset styles that you can apply to shapes. If you omit this property, it defaults to
    /// the document's built-in shape styles.
    public var shapeStyles: [StylesheetShapeStyleSchema]?
    /// The preset table styles. Each entry groups the styles that make up one table style
    /// preset: the table as a whole, its cell borders, and the cell and text styles that the
    /// body, header rows, header columns, and footer rows use.
    public var tableStyleCollections: [StylesheetTableStyleCollectionSchema]?
    /// The preset styles that you can apply to text boxes. If you omit this property, it
    /// defaults to the document's built-in text box styles.
    public var textboxStyles: [StylesheetShapeStyleSchema]?
    public var typeIdentifier: StylesheetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case characterStyles = "character_styles"
        case imageStyles = "image_styles"
        case lineStyles = "line_styles"
        case listStyles = "list_styles"
        case movieStyles = "movie_styles"
        case paragraphStyles = "paragraph_styles"
        case presetIdentifier = "preset_identifier"
        case shapeStyles = "shape_styles"
        case tableStyleCollections = "table_style_collections"
        case textboxStyles = "textbox_styles"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(characterStyles: [StylesheetCharacterStyleSchema]?, imageStyles: [StylesheetMediaStyleSchema]?, lineStyles: [StylesheetShapeStyleSchema]?, listStyles: [StylesheetListStyleSchema]?, movieStyles: [StylesheetMediaStyleSchema]?, paragraphStyles: [StylesheetParagraphStyleSchema]?, presetIdentifier: String?, shapeStyles: [StylesheetShapeStyleSchema]?, tableStyleCollections: [StylesheetTableStyleCollectionSchema]?, textboxStyles: [StylesheetShapeStyleSchema]?, typeIdentifier: StylesheetSchemaTypeIdentifier?, version: String?) {
        self.characterStyles = characterStyles
        self.imageStyles = imageStyles
        self.lineStyles = lineStyles
        self.listStyles = listStyles
        self.movieStyles = movieStyles
        self.paragraphStyles = paragraphStyles
        self.presetIdentifier = presetIdentifier
        self.shapeStyles = shapeStyles
        self.tableStyleCollections = tableStyleCollections
        self.textboxStyles = textboxStyles
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: StylesheetSchema convenience initializers and mutators

public extension StylesheetSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(StylesheetSchema.self, from: data)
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
        characterStyles: [StylesheetCharacterStyleSchema]?? = nil,
        imageStyles: [StylesheetMediaStyleSchema]?? = nil,
        lineStyles: [StylesheetShapeStyleSchema]?? = nil,
        listStyles: [StylesheetListStyleSchema]?? = nil,
        movieStyles: [StylesheetMediaStyleSchema]?? = nil,
        paragraphStyles: [StylesheetParagraphStyleSchema]?? = nil,
        presetIdentifier: String?? = nil,
        shapeStyles: [StylesheetShapeStyleSchema]?? = nil,
        tableStyleCollections: [StylesheetTableStyleCollectionSchema]?? = nil,
        textboxStyles: [StylesheetShapeStyleSchema]?? = nil,
        typeIdentifier: StylesheetSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> StylesheetSchema {
        return StylesheetSchema(
            characterStyles: characterStyles ?? self.characterStyles,
            imageStyles: imageStyles ?? self.imageStyles,
            lineStyles: lineStyles ?? self.lineStyles,
            listStyles: listStyles ?? self.listStyles,
            movieStyles: movieStyles ?? self.movieStyles,
            paragraphStyles: paragraphStyles ?? self.paragraphStyles,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            shapeStyles: shapeStyles ?? self.shapeStyles,
            tableStyleCollections: tableStyleCollections ?? self.tableStyleCollections,
            textboxStyles: textboxStyles ?? self.textboxStyles,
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
