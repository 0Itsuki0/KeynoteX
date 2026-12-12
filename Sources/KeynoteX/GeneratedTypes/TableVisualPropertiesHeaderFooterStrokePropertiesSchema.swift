import Foundation

/// The outer border, body separator, and interior gridlines of the footer-rows region, plus
/// visibility toggles.
///
/// The borders, gridlines, and visibility toggles of a table's header or footer region.
///
/// The same type is used for header rows, header columns, and footer rows; the region it
/// describes depends on which of the table's visual properties holds it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.VisualProperties.HeaderFooterStrokeProperties
/// for full documentation.
///
/// The outer border, body separator, and interior gridlines of the header-columns region,
/// plus visibility toggles.
///
/// The outer border, body separator, and interior gridlines of the header-rows region, plus
/// visibility toggles.
// MARK: - TableVisualPropertiesHeaderFooterStrokePropertiesSchema
public struct TableVisualPropertiesHeaderFooterStrokePropertiesSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the strokes that run across the region are visible: the vertical strokes for
    /// header and footer rows, and the horizontal strokes for header columns.
    public var acrossStrokesVisible: Bool?
    /// The outer border around the region.
    public var borderStroke: StrokeSchema?
    /// The horizontal gridlines between cells inside the region.
    public var horizontalStroke: StrokeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The stroke that separates this region from the adjacent body.
    public var separatorStroke: StrokeSchema?
    /// Whether `separator_stroke` is visible.
    public var separatorVisible: Bool?
    public var typeIdentifier: TableVisualPropertiesHeaderFooterStrokePropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The vertical gridlines between cells inside the region.
    public var verticalStroke: StrokeSchema?

    public enum CodingKeys: String, CodingKey {
        case acrossStrokesVisible = "across_strokes_visible"
        case borderStroke = "border_stroke"
        case horizontalStroke = "horizontal_stroke"
        case presetIdentifier = "preset_identifier"
        case separatorStroke = "separator_stroke"
        case separatorVisible = "separator_visible"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case verticalStroke = "vertical_stroke"
    }

    public init(acrossStrokesVisible: Bool?, borderStroke: StrokeSchema?, horizontalStroke: StrokeSchema?, presetIdentifier: String?, separatorStroke: StrokeSchema?, separatorVisible: Bool?, typeIdentifier: TableVisualPropertiesHeaderFooterStrokePropertiesSchemaTypeIdentifier?, version: String?, verticalStroke: StrokeSchema?) {
        self.acrossStrokesVisible = acrossStrokesVisible
        self.borderStroke = borderStroke
        self.horizontalStroke = horizontalStroke
        self.presetIdentifier = presetIdentifier
        self.separatorStroke = separatorStroke
        self.separatorVisible = separatorVisible
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.verticalStroke = verticalStroke
    }
}

// MARK: TableVisualPropertiesHeaderFooterStrokePropertiesSchema convenience initializers and mutators

public extension TableVisualPropertiesHeaderFooterStrokePropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableVisualPropertiesHeaderFooterStrokePropertiesSchema.self, from: data)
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
        acrossStrokesVisible: Bool?? = nil,
        borderStroke: StrokeSchema?? = nil,
        horizontalStroke: StrokeSchema?? = nil,
        presetIdentifier: String?? = nil,
        separatorStroke: StrokeSchema?? = nil,
        separatorVisible: Bool?? = nil,
        typeIdentifier: TableVisualPropertiesHeaderFooterStrokePropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        verticalStroke: StrokeSchema?? = nil
    ) -> TableVisualPropertiesHeaderFooterStrokePropertiesSchema {
        return TableVisualPropertiesHeaderFooterStrokePropertiesSchema(
            acrossStrokesVisible: acrossStrokesVisible ?? self.acrossStrokesVisible,
            borderStroke: borderStroke ?? self.borderStroke,
            horizontalStroke: horizontalStroke ?? self.horizontalStroke,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            separatorStroke: separatorStroke ?? self.separatorStroke,
            separatorVisible: separatorVisible ?? self.separatorVisible,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            verticalStroke: verticalStroke ?? self.verticalStroke
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
