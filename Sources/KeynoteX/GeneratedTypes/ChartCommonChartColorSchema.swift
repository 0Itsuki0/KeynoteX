import Foundation

/// One entry in a chart's series styles.
///
/// An entry carries only a fill; a series' stroke isn't part of the list.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartCommon.ChartColor
/// for full documentation.
// MARK: - ChartCommonChartColorSchema
public struct ChartCommonChartColorSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var fill: FillSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartCommonChartColorSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case fill = "fill"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(fill: FillSchema?, presetIdentifier: String?, typeIdentifier: ChartCommonChartColorSchemaTypeIdentifier?, version: String?) {
        self.fill = fill
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartCommonChartColorSchema convenience initializers and mutators

public extension ChartCommonChartColorSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartCommonChartColorSchema.self, from: data)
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
        fill: FillSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartCommonChartColorSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartCommonChartColorSchema {
        return ChartCommonChartColorSchema(
            fill: fill ?? self.fill,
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
