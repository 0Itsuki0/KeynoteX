import Foundation

/// The placement and label text style of the chart's legend. This value doesn't control
/// whether the legend appears (see `show_legend`), and it only applies to a chart that has a
/// legend.
///
/// The legend of a chart.
///
/// Its position is an offset from the center of the plot area rather than a position on the
/// slide. Whether it's shown is set by `ChartCommon.show_legend`, and its entry labels come
/// from the chart's series.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartLegend for full
/// documentation.
// MARK: - ChartLegendSchema
public struct ChartLegendSchema: Codable, Hashable, Equatable, Sendable {
    /// The legend's position and size. `Geometry.position` is the offset from the center of the
    /// chart's plot area to the legend's top-left corner, so either coordinate can be negative,
    /// and `Geometry.size` is its width and height. `Geometry.angle`,
    /// `Geometry.flip_horizontally`, `Geometry.width_valid`, and `Geometry.height_valid` don't
    /// apply to a legend and aren't preserved.
    @Indirect public var geometry: GeometrySchema?
    /// The text style of the legend labels, such as their font, size, and alignment.
    @Indirect public var labelTextStyle: ParagraphPropertiesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartLegendSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case geometry = "geometry"
        case labelTextStyle = "label_text_style"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(geometry: GeometrySchema?, labelTextStyle: ParagraphPropertiesSchema?, presetIdentifier: String?, typeIdentifier: ChartLegendSchemaTypeIdentifier?, version: String?) {
        self.geometry = geometry
        self.labelTextStyle = labelTextStyle
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartLegendSchema convenience initializers and mutators

public extension ChartLegendSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartLegendSchema.self, from: data)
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
        geometry: GeometrySchema?? = nil,
        labelTextStyle: ParagraphPropertiesSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartLegendSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartLegendSchema {
        return ChartLegendSchema(
            geometry: geometry ?? self.geometry,
            labelTextStyle: labelTextStyle ?? self.labelTextStyle,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
