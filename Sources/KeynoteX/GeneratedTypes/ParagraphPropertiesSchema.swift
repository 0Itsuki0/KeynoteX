import Foundation

/// The paragraph-level style, such as alignment and spacing, for the label's text. If it's
/// absent, the theme's paragraph style is used.
///
/// The paragraph-level properties of text.
///
/// A `preset_identifier` here is matched against the document stylesheet's paragraph styles
/// before the presets in `presets.json`, and an identifier that matches neither is silently
/// ignored. An omitted property is inherited from that preset and its parent presets, or
/// from the style these properties refine, such as a table region's text style; a `null`
/// clears it instead. `borders` and `character_properties` don't accept a `null`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ParagraphProperties
/// for full documentation.
///
/// The text style of the axis labels, such as their font, size, and alignment.
///
/// The text style of the axis title, such as its font, size, and alignment.
///
/// The text style of the legend labels, such as their font, size, and alignment.
///
/// The text style of value labels drawn outside the series element.
///
/// The text style of value labels drawn inside the series element.
///
/// Paragraph-level style, such as alignment and spacing, for the shape's text.
///
/// The default paragraph and text style for body cells in the column.
/// `Table.Cell.text_properties` overrides it for an individual cell.
///
/// The text styling to apply when the predicate is true.
///
/// The cell's paragraph and text style override (font, size, color, and alignment). If it's
/// set, it overrides the table-, column-, and row-level defaults for this cell only.
///
/// The default paragraph and text style for cells in the row. It overrides the table and
/// column defaults, and `Table.Cell.text_properties` overrides it for an individual cell.
///
/// The default paragraph and text style (font, size, color, and alignment) applied to body
/// cells.
///
/// The default text style for footer rows. It overrides `body_text_properties` for the cells
/// in the bottom `Table.number_of_footer_rows` rows.
///
/// The default text style for header columns. It overrides `body_text_properties` for the
/// cells in the leading `Table.number_of_header_columns` columns.
///
/// The default text style for header rows. It overrides `body_text_properties` for the cells
/// in the top `Table.number_of_header_rows` rows.
///
/// Paragraph-level style, such as alignment and spacing, for the text box's text.
///
/// The paragraph properties for this paragraph. When `preset_identifier` is set, the
/// paragraph inherits from a stylesheet paragraph style; otherwise, the properties are given
/// here.
///
/// A set of properties that define the default paragraph formatting for text inside the
/// shape. It's absent when the style carries no default.
///
/// The properties that make up the style. When a `preset_identifier` is present, the entry
/// is only a reference and carries no property values; otherwise, this is the style's
/// complete set of resolved properties.
// MARK: - ParagraphPropertiesSchema
public struct ParagraphPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    public var alignment: ParagraphPropertiesAlignmentTypeSchema?
    /// The paragraph's border or rule style.
    @Indirect public var borders: ParagraphPropertiesBorderStyleTypeSchema?
    /// The additional character properties to apply to the paragraph.
    @Indirect public var characterProperties: CharacterPropertiesSchema?
    public var decimalTab: String?
    public var defaultTabs: Double?
    @Indirect public var fill: ColorSchema?
    public var firstLineIndent: Double?
    public var followingStyle: String?
    public var hyphenate: Bool?
    public var keepLinesTogether: Bool?
    public var keepWithNext: Bool?
    public var leftIndent: Double?
    @Indirect public var lineSpacing: LineSpacingTypeSchema?
    public var listStyle: String?
    public var outlineLevel: Int?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var preventWidow: Bool?
    public var rightIndent: Double?
    public var showInBookmarks: Bool?
    public var showInTocnavigator: Bool?
    public var spaceAfter: Double?
    public var spaceBefore: Double?
    public var startOnNewPage: Bool?
    public var tabs: [TabStopTypeSchema]?
    public let typeIdentifier: ParagraphPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case alignment = "alignment"
        case borders = "borders"
        case characterProperties = "character_properties"
        case decimalTab = "decimal_tab"
        case defaultTabs = "default_tabs"
        case fill = "fill"
        case firstLineIndent = "first_line_indent"
        case followingStyle = "following_style"
        case hyphenate = "hyphenate"
        case keepLinesTogether = "keep_lines_together"
        case keepWithNext = "keep_with_next"
        case leftIndent = "left_indent"
        case lineSpacing = "line_spacing"
        case listStyle = "list_style"
        case outlineLevel = "outline_level"
        case presetIdentifier = "preset_identifier"
        case preventWidow = "prevent_widow"
        case rightIndent = "right_indent"
        case showInBookmarks = "show_in_bookmarks"
        case showInTocnavigator = "show_in_tocnavigator"
        case spaceAfter = "space_after"
        case spaceBefore = "space_before"
        case startOnNewPage = "start_on_new_page"
        case tabs = "tabs"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(alignment: ParagraphPropertiesAlignmentTypeSchema?, borders: ParagraphPropertiesBorderStyleTypeSchema?, characterProperties: CharacterPropertiesSchema?, decimalTab: String?, defaultTabs: Double?, fill: ColorSchema?, firstLineIndent: Double?, followingStyle: String?, hyphenate: Bool?, keepLinesTogether: Bool?, keepWithNext: Bool?, leftIndent: Double?, lineSpacing: LineSpacingTypeSchema?, listStyle: String?, outlineLevel: Int?, presetIdentifier: String?, preventWidow: Bool?, rightIndent: Double?, showInBookmarks: Bool?, showInTocnavigator: Bool?, spaceAfter: Double?, spaceBefore: Double?, startOnNewPage: Bool?, tabs: [TabStopTypeSchema]?, typeIdentifier: ParagraphPropertiesSchemaTypeIdentifier?, version: String?) {
        self.alignment = alignment
        self.borders = borders
        self.characterProperties = characterProperties
        self.decimalTab = decimalTab
        self.defaultTabs = defaultTabs
        self.fill = fill
        self.firstLineIndent = firstLineIndent
        self.followingStyle = followingStyle
        self.hyphenate = hyphenate
        self.keepLinesTogether = keepLinesTogether
        self.keepWithNext = keepWithNext
        self.leftIndent = leftIndent
        self.lineSpacing = lineSpacing
        self.listStyle = listStyle
        self.outlineLevel = outlineLevel
        self.presetIdentifier = presetIdentifier
        self.preventWidow = preventWidow
        self.rightIndent = rightIndent
        self.showInBookmarks = showInBookmarks
        self.showInTocnavigator = showInTocnavigator
        self.spaceAfter = spaceAfter
        self.spaceBefore = spaceBefore
        self.startOnNewPage = startOnNewPage
        self.tabs = tabs
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ParagraphPropertiesSchema convenience initializers and mutators

public extension ParagraphPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ParagraphPropertiesSchema.self, from: data)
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
        alignment: ParagraphPropertiesAlignmentTypeSchema?? = nil,
        borders: ParagraphPropertiesBorderStyleTypeSchema?? = nil,
        characterProperties: CharacterPropertiesSchema?? = nil,
        decimalTab: String?? = nil,
        defaultTabs: Double?? = nil,
        fill: ColorSchema?? = nil,
        firstLineIndent: Double?? = nil,
        followingStyle: String?? = nil,
        hyphenate: Bool?? = nil,
        keepLinesTogether: Bool?? = nil,
        keepWithNext: Bool?? = nil,
        leftIndent: Double?? = nil,
        lineSpacing: LineSpacingTypeSchema?? = nil,
        listStyle: String?? = nil,
        outlineLevel: Int?? = nil,
        presetIdentifier: String?? = nil,
        preventWidow: Bool?? = nil,
        rightIndent: Double?? = nil,
        showInBookmarks: Bool?? = nil,
        showInTocnavigator: Bool?? = nil,
        spaceAfter: Double?? = nil,
        spaceBefore: Double?? = nil,
        startOnNewPage: Bool?? = nil,
        tabs: [TabStopTypeSchema]?? = nil,
        typeIdentifier: ParagraphPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ParagraphPropertiesSchema {
        return ParagraphPropertiesSchema(
            alignment: alignment ?? self.alignment,
            borders: borders ?? self.borders,
            characterProperties: characterProperties ?? self.characterProperties,
            decimalTab: decimalTab ?? self.decimalTab,
            defaultTabs: defaultTabs ?? self.defaultTabs,
            fill: fill ?? self.fill,
            firstLineIndent: firstLineIndent ?? self.firstLineIndent,
            followingStyle: followingStyle ?? self.followingStyle,
            hyphenate: hyphenate ?? self.hyphenate,
            keepLinesTogether: keepLinesTogether ?? self.keepLinesTogether,
            keepWithNext: keepWithNext ?? self.keepWithNext,
            leftIndent: leftIndent ?? self.leftIndent,
            lineSpacing: lineSpacing ?? self.lineSpacing,
            listStyle: listStyle ?? self.listStyle,
            outlineLevel: outlineLevel ?? self.outlineLevel,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            preventWidow: preventWidow ?? self.preventWidow,
            rightIndent: rightIndent ?? self.rightIndent,
            showInBookmarks: showInBookmarks ?? self.showInBookmarks,
            showInTocnavigator: showInTocnavigator ?? self.showInTocnavigator,
            spaceAfter: spaceAfter ?? self.spaceAfter,
            spaceBefore: spaceBefore ?? self.spaceBefore,
            startOnNewPage: startOnNewPage ?? self.startOnNewPage,
            tabs: tabs ?? self.tabs,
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
