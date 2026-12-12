import Foundation

/// One of a table's stroke presets.
///
/// Applying the preset strokes each edge listed in `visible_edges` and clears every edge not
/// listed. Interior edges take `horizontal_stroke` or `vertical_stroke`, and outer edges
/// take `exterior_stroke`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.VisualProperties.StrokePreset
/// for full documentation.
// MARK: - TableVisualPropertiesStrokePresetSchema
public struct TableVisualPropertiesStrokePresetSchema: Codable, Hashable, Equatable, Sendable {
    /// The stroke applied to the outer border edges this preset turns on.
    public var exteriorStroke: StrokeSchema?
    /// The stroke applied to the interior horizontal gridlines this preset turns on.
    public var horizontalStroke: StrokeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableVisualPropertiesStrokePresetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The stroke applied to the interior vertical gridlines this preset turns on.
    public var verticalStroke: StrokeSchema?
    /// The edges this preset strokes; every edge left out is cleared when the preset is applied.
    /// Order isn't meaningful and each edge must appear at most once. An empty list is the *no
    /// borders* preset.
    public var visibleEdges: [TableVisualPropertiesStrokePresetEdgeSchema]?

    public enum CodingKeys: String, CodingKey {
        case exteriorStroke = "exterior_stroke"
        case horizontalStroke = "horizontal_stroke"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case verticalStroke = "vertical_stroke"
        case visibleEdges = "visible_edges"
    }

    public init(exteriorStroke: StrokeSchema?, horizontalStroke: StrokeSchema?, presetIdentifier: String?, typeIdentifier: TableVisualPropertiesStrokePresetSchemaTypeIdentifier?, version: String?, verticalStroke: StrokeSchema?, visibleEdges: [TableVisualPropertiesStrokePresetEdgeSchema]?) {
        self.exteriorStroke = exteriorStroke
        self.horizontalStroke = horizontalStroke
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.verticalStroke = verticalStroke
        self.visibleEdges = visibleEdges
    }
}

// MARK: TableVisualPropertiesStrokePresetSchema convenience initializers and mutators

public extension TableVisualPropertiesStrokePresetSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableVisualPropertiesStrokePresetSchema.self, from: data)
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
        exteriorStroke: StrokeSchema?? = nil,
        horizontalStroke: StrokeSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableVisualPropertiesStrokePresetSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        verticalStroke: StrokeSchema?? = nil,
        visibleEdges: [TableVisualPropertiesStrokePresetEdgeSchema]?? = nil
    ) -> TableVisualPropertiesStrokePresetSchema {
        return TableVisualPropertiesStrokePresetSchema(
            exteriorStroke: exteriorStroke ?? self.exteriorStroke,
            horizontalStroke: horizontalStroke ?? self.horizontalStroke,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            verticalStroke: verticalStroke ?? self.verticalStroke,
            visibleEdges: visibleEdges ?? self.visibleEdges
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
