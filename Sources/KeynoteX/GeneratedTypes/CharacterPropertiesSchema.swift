import Foundation

/// The additional character properties to apply to the paragraph.
///
/// The character-level properties of text.
///
/// A `preset_identifier` here is matched against the document stylesheet's character styles
/// before the presets in `presets.json`, and an identifier that matches neither is silently
/// ignored. An omitted property is inherited from that preset, from the enclosing style's
/// parent chain, and, for a text run, from the paragraph style in effect; a `null` clears it
/// instead.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/CharacterProperties
/// for full documentation.
///
/// The character properties for this run. When `preset_identifier` is set, the run inherits
/// from a stylesheet character style; otherwise, the properties are written in the run
/// itself.
///
/// The properties that make up the style. When a `preset_identifier` is present, the entry
/// is only a reference and carries no property values; otherwise, this is the style's
/// complete set of resolved properties.
// MARK: - CharacterPropertiesSchema
public struct CharacterPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var backgroundColor: ColorSchema?
    public var baseline: CharacterPropertiesBaselineTypeSchema?
    public var baselineShift: Double?
    public var bold: Bool?
    public var capitalization: CharacterPropertiesCapitalizationTypeSchema?
    @Indirect public var characterFill: CharacterFillClass?
    public var characterFillShouldFillContainer: Bool?
    public var compatibilityFontName: String?
    public var emphasisMark: String?
    public var fontFeatures: [CharacterPropertiesFontFeaturesTypeSchema]?
    public var fontName: String?
    public var fontSize: Double?
    public var isNamedPointSize: Bool?
    public var italic: Bool?
    public var language: String?
    public var ligatures: CharacterPropertiesLigatureTypeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var shadow: Shadow?
    public var strikethrough: CharacterPropertiesStrikethroughTypeSchema?
    @Indirect public var strikethroughColor: ColorSchema?
    public var strikethroughWidth: Double?
    public var stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?
    public var tracking: Double?
    public var typeIdentifier: CharacterPropertiesSchemaTypeIdentifier?
    public var underline: CharacterPropertiesUnderlineTypeSchema?
    @Indirect public var underlineColor: ColorSchema?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var wordStrikethrough: Bool?
    public var wordUnderline: Bool?
    public var writingDirection: WritingDirectionTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case backgroundColor = "background_color"
        case baseline = "baseline"
        case baselineShift = "baseline_shift"
        case bold = "bold"
        case capitalization = "capitalization"
        case characterFill = "character_fill"
        case characterFillShouldFillContainer = "character_fill_should_fill_container"
        case compatibilityFontName = "compatibility_font_name"
        case emphasisMark = "emphasis_mark"
        case fontFeatures = "font_features"
        case fontName = "font_name"
        case fontSize = "font_size"
        case isNamedPointSize = "is_named_point_size"
        case italic = "italic"
        case language = "language"
        case ligatures = "ligatures"
        case presetIdentifier = "preset_identifier"
        case shadow = "shadow"
        case strikethrough = "strikethrough"
        case strikethroughColor = "strikethrough_color"
        case strikethroughWidth = "strikethrough_width"
        case stroke = "stroke"
        case tracking = "tracking"
        case typeIdentifier = "type_identifier"
        case underline = "underline"
        case underlineColor = "underline_color"
        case version = "version"
        case wordStrikethrough = "word_strikethrough"
        case wordUnderline = "word_underline"
        case writingDirection = "writing_direction"
    }

    public init(backgroundColor: ColorSchema?, baseline: CharacterPropertiesBaselineTypeSchema?, baselineShift: Double?, bold: Bool?, capitalization: CharacterPropertiesCapitalizationTypeSchema?, characterFill: CharacterFillClass?, characterFillShouldFillContainer: Bool?, compatibilityFontName: String?, emphasisMark: String?, fontFeatures: [CharacterPropertiesFontFeaturesTypeSchema]?, fontName: String?, fontSize: Double?, isNamedPointSize: Bool?, italic: Bool?, language: String?, ligatures: CharacterPropertiesLigatureTypeSchema?, presetIdentifier: String?, shadow: Shadow?, strikethrough: CharacterPropertiesStrikethroughTypeSchema?, strikethroughColor: ColorSchema?, strikethroughWidth: Double?, stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?, tracking: Double?, typeIdentifier: CharacterPropertiesSchemaTypeIdentifier?, underline: CharacterPropertiesUnderlineTypeSchema?, underlineColor: ColorSchema?, version: String?, wordStrikethrough: Bool?, wordUnderline: Bool?, writingDirection: WritingDirectionTypeSchema?) {
        self.backgroundColor = backgroundColor
        self.baseline = baseline
        self.baselineShift = baselineShift
        self.bold = bold
        self.capitalization = capitalization
        self.characterFill = characterFill
        self.characterFillShouldFillContainer = characterFillShouldFillContainer
        self.compatibilityFontName = compatibilityFontName
        self.emphasisMark = emphasisMark
        self.fontFeatures = fontFeatures
        self.fontName = fontName
        self.fontSize = fontSize
        self.isNamedPointSize = isNamedPointSize
        self.italic = italic
        self.language = language
        self.ligatures = ligatures
        self.presetIdentifier = presetIdentifier
        self.shadow = shadow
        self.strikethrough = strikethrough
        self.strikethroughColor = strikethroughColor
        self.strikethroughWidth = strikethroughWidth
        self.stroke = stroke
        self.tracking = tracking
        self.typeIdentifier = typeIdentifier
        self.underline = underline
        self.underlineColor = underlineColor
        self.version = version
        self.wordStrikethrough = wordStrikethrough
        self.wordUnderline = wordUnderline
        self.writingDirection = writingDirection
    }
}

// MARK: CharacterPropertiesSchema convenience initializers and mutators

public extension CharacterPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CharacterPropertiesSchema.self, from: data)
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
        backgroundColor: ColorSchema?? = nil,
        baseline: CharacterPropertiesBaselineTypeSchema?? = nil,
        baselineShift: Double?? = nil,
        bold: Bool?? = nil,
        capitalization: CharacterPropertiesCapitalizationTypeSchema?? = nil,
        characterFill: CharacterFillClass?? = nil,
        characterFillShouldFillContainer: Bool?? = nil,
        compatibilityFontName: String?? = nil,
        emphasisMark: String?? = nil,
        fontFeatures: [CharacterPropertiesFontFeaturesTypeSchema]?? = nil,
        fontName: String?? = nil,
        fontSize: Double?? = nil,
        isNamedPointSize: Bool?? = nil,
        italic: Bool?? = nil,
        language: String?? = nil,
        ligatures: CharacterPropertiesLigatureTypeSchema?? = nil,
        presetIdentifier: String?? = nil,
        shadow: Shadow?? = nil,
        strikethrough: CharacterPropertiesStrikethroughTypeSchema?? = nil,
        strikethroughColor: ColorSchema?? = nil,
        strikethroughWidth: Double?? = nil,
        stroke: ParagraphPropertiesBorderStyleTypeSchemaStroke?? = nil,
        tracking: Double?? = nil,
        typeIdentifier: CharacterPropertiesSchemaTypeIdentifier?? = nil,
        underline: CharacterPropertiesUnderlineTypeSchema?? = nil,
        underlineColor: ColorSchema?? = nil,
        version: String?? = nil,
        wordStrikethrough: Bool?? = nil,
        wordUnderline: Bool?? = nil,
        writingDirection: WritingDirectionTypeSchema?? = nil
    ) -> CharacterPropertiesSchema {
        return CharacterPropertiesSchema(
            backgroundColor: backgroundColor ?? self.backgroundColor,
            baseline: baseline ?? self.baseline,
            baselineShift: baselineShift ?? self.baselineShift,
            bold: bold ?? self.bold,
            capitalization: capitalization ?? self.capitalization,
            characterFill: characterFill ?? self.characterFill,
            characterFillShouldFillContainer: characterFillShouldFillContainer ?? self.characterFillShouldFillContainer,
            compatibilityFontName: compatibilityFontName ?? self.compatibilityFontName,
            emphasisMark: emphasisMark ?? self.emphasisMark,
            fontFeatures: fontFeatures ?? self.fontFeatures,
            fontName: fontName ?? self.fontName,
            fontSize: fontSize ?? self.fontSize,
            isNamedPointSize: isNamedPointSize ?? self.isNamedPointSize,
            italic: italic ?? self.italic,
            language: language ?? self.language,
            ligatures: ligatures ?? self.ligatures,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            shadow: shadow ?? self.shadow,
            strikethrough: strikethrough ?? self.strikethrough,
            strikethroughColor: strikethroughColor ?? self.strikethroughColor,
            strikethroughWidth: strikethroughWidth ?? self.strikethroughWidth,
            stroke: stroke ?? self.stroke,
            tracking: tracking ?? self.tracking,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            underline: underline ?? self.underline,
            underlineColor: underlineColor ?? self.underlineColor,
            version: version ?? self.version,
            wordStrikethrough: wordStrikethrough ?? self.wordStrikethrough,
            wordUnderline: wordUnderline ?? self.wordUnderline,
            writingDirection: writingDirection ?? self.writingDirection
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
