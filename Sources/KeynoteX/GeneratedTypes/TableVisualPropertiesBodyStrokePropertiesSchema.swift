import Foundation

/// The outer borders and interior gridlines of the body region, and their visibility
/// toggles.
///
/// The borders and gridlines of a table's body region, and their visibility.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.VisualProperties.BodyStrokeProperties
/// for full documentation.
// MARK: - TableVisualPropertiesBodyStrokePropertiesSchema
public struct TableVisualPropertiesBodyStrokePropertiesSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether the body's outer border strokes (`horizontal_border_stroke` and
    /// `vertical_border_stroke`) are visible. It's the main visibility setting for both.
    public var borderStrokesVisible: Bool?
    /// The outer top and bottom borders of the body region.
    public var horizontalBorderStroke: StrokeSchema?
    /// The horizontal gridlines between body rows (interior only; the outer borders are
    /// `horizontal_border_stroke`).
    public var horizontalStroke: StrokeSchema?
    /// Whether the body's horizontal gridlines are visible. It's their main visibility setting.
    public var horizontalStrokesVisible: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableVisualPropertiesBodyStrokePropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The outer left and right borders of the body region.
    public var verticalBorderStroke: StrokeSchema?
    /// The vertical gridlines between body columns (interior only; the outer borders are
    /// `vertical_border_stroke`).
    public var verticalStroke: StrokeSchema?
    /// Whether the body's vertical gridlines are visible. It's their main visibility setting.
    public var verticalStrokesVisible: Bool?

    public enum CodingKeys: String, CodingKey {
        case borderStrokesVisible = "border_strokes_visible"
        case horizontalBorderStroke = "horizontal_border_stroke"
        case horizontalStroke = "horizontal_stroke"
        case horizontalStrokesVisible = "horizontal_strokes_visible"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case verticalBorderStroke = "vertical_border_stroke"
        case verticalStroke = "vertical_stroke"
        case verticalStrokesVisible = "vertical_strokes_visible"
    }

    public init(borderStrokesVisible: Bool?, horizontalBorderStroke: StrokeSchema?, horizontalStroke: StrokeSchema?, horizontalStrokesVisible: Bool?, presetIdentifier: String?, typeIdentifier: TableVisualPropertiesBodyStrokePropertiesSchemaTypeIdentifier?, version: String?, verticalBorderStroke: StrokeSchema?, verticalStroke: StrokeSchema?, verticalStrokesVisible: Bool?) {
        self.borderStrokesVisible = borderStrokesVisible
        self.horizontalBorderStroke = horizontalBorderStroke
        self.horizontalStroke = horizontalStroke
        self.horizontalStrokesVisible = horizontalStrokesVisible
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.verticalBorderStroke = verticalBorderStroke
        self.verticalStroke = verticalStroke
        self.verticalStrokesVisible = verticalStrokesVisible
    }
}

// MARK: TableVisualPropertiesBodyStrokePropertiesSchema convenience initializers and mutators

public extension TableVisualPropertiesBodyStrokePropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableVisualPropertiesBodyStrokePropertiesSchema.self, from: data)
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
        borderStrokesVisible: Bool?? = nil,
        horizontalBorderStroke: StrokeSchema?? = nil,
        horizontalStroke: StrokeSchema?? = nil,
        horizontalStrokesVisible: Bool?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableVisualPropertiesBodyStrokePropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        verticalBorderStroke: StrokeSchema?? = nil,
        verticalStroke: StrokeSchema?? = nil,
        verticalStrokesVisible: Bool?? = nil
    ) -> TableVisualPropertiesBodyStrokePropertiesSchema {
        return TableVisualPropertiesBodyStrokePropertiesSchema(
            borderStrokesVisible: borderStrokesVisible ?? self.borderStrokesVisible,
            horizontalBorderStroke: horizontalBorderStroke ?? self.horizontalBorderStroke,
            horizontalStroke: horizontalStroke ?? self.horizontalStroke,
            horizontalStrokesVisible: horizontalStrokesVisible ?? self.horizontalStrokesVisible,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            verticalBorderStroke: verticalBorderStroke ?? self.verticalBorderStroke,
            verticalStroke: verticalStroke ?? self.verticalStroke,
            verticalStrokesVisible: verticalStrokesVisible ?? self.verticalStrokesVisible
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
