import Foundation

/// The table-wide style settings, which include alternating-row fill, writing direction,
/// auto-resize, rounded corners, and other settings for the whole table. Strokes are set in
/// each region's stroke properties (`body_stroke_properties` and its header-row,
/// header-column, and footer-row counterparts), and cell settings in the matching cell
/// properties.
///
/// The style settings that apply to a whole table.
///
/// A `preset_identifier` here is matched against the overall style of each table style
/// collection in the document stylesheet by the numeric slot in the identifier rather than
/// by the whole string, so an identifier not in that form resolves to the first slot. When
/// no collection matches, the first table style in the stylesheet is used.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.VisualProperties.OverallProperties
/// for full documentation.
// MARK: - TableVisualPropertiesOverallPropertiesSchema
public struct TableVisualPropertiesOverallPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var alternatingRowsFill: CharacterFillClass?
    /// Whether the table grows and shrinks to fit its content rather than keeping fixed row and
    /// column sizes.
    public var autoResize: Bool?
    /// Whether the table uses spreadsheet-style interaction (cell selection, navigation, and
    /// fill handles). Keynote writes `false`; when no value is given, `true` is used.
    public var behavesLikeSpreadsheet: Bool?
    /// Whether every other body row is filled with `alternating_rows_fill` to produce a banded
    /// look.
    public var hasAlternatingRows: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether the table outline uses rounded corners. Keynote always writes `false` and ignores
    /// the value when it reads a document.
    public var roundedCorners: Bool?
    /// The border and gridline stroke presets available for this table, in order. They are
    /// choices that can be applied, not a description of the table's borders and gridlines. A
    /// list shorter than 15 entries is padded with generated presets, and a longer one is
    /// truncated.
    public var strokePresets: [TableVisualPropertiesStrokePresetSchema]?
    public var typeIdentifier: TableVisualPropertiesOverallPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The default writing direction for the table (left-to-right, right-to-left, or natural).
    public var writingDirection: WritingDirectionTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case alternatingRowsFill = "alternating_rows_fill"
        case autoResize = "auto_resize"
        case behavesLikeSpreadsheet = "behaves_like_spreadsheet"
        case hasAlternatingRows = "has_alternating_rows"
        case presetIdentifier = "preset_identifier"
        case roundedCorners = "rounded_corners"
        case strokePresets = "stroke_presets"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case writingDirection = "writing_direction"
    }

    public init(alternatingRowsFill: CharacterFillClass?, autoResize: Bool?, behavesLikeSpreadsheet: Bool?, hasAlternatingRows: Bool?, presetIdentifier: String?, roundedCorners: Bool?, strokePresets: [TableVisualPropertiesStrokePresetSchema]?, typeIdentifier: TableVisualPropertiesOverallPropertiesSchemaTypeIdentifier?, version: String?, writingDirection: WritingDirectionTypeSchema?) {
        self.alternatingRowsFill = alternatingRowsFill
        self.autoResize = autoResize
        self.behavesLikeSpreadsheet = behavesLikeSpreadsheet
        self.hasAlternatingRows = hasAlternatingRows
        self.presetIdentifier = presetIdentifier
        self.roundedCorners = roundedCorners
        self.strokePresets = strokePresets
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.writingDirection = writingDirection
    }
}

// MARK: TableVisualPropertiesOverallPropertiesSchema convenience initializers and mutators

public extension TableVisualPropertiesOverallPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableVisualPropertiesOverallPropertiesSchema.self, from: data)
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
        alternatingRowsFill: CharacterFillClass?? = nil,
        autoResize: Bool?? = nil,
        behavesLikeSpreadsheet: Bool?? = nil,
        hasAlternatingRows: Bool?? = nil,
        presetIdentifier: String?? = nil,
        roundedCorners: Bool?? = nil,
        strokePresets: [TableVisualPropertiesStrokePresetSchema]?? = nil,
        typeIdentifier: TableVisualPropertiesOverallPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        writingDirection: WritingDirectionTypeSchema?? = nil
    ) -> TableVisualPropertiesOverallPropertiesSchema {
        return TableVisualPropertiesOverallPropertiesSchema(
            alternatingRowsFill: alternatingRowsFill ?? self.alternatingRowsFill,
            autoResize: autoResize ?? self.autoResize,
            behavesLikeSpreadsheet: behavesLikeSpreadsheet ?? self.behavesLikeSpreadsheet,
            hasAlternatingRows: hasAlternatingRows ?? self.hasAlternatingRows,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            roundedCorners: roundedCorners ?? self.roundedCorners,
            strokePresets: strokePresets ?? self.strokePresets,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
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
