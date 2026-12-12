import Foundation

/// An arrangement of a text area into columns of equal width.
///
/// Only `count` and `gutter_width` are specified; each column takes an equal share of the
/// width the gutters leave. The gutters together are clamped to 75% of the text width, so a
/// large `gutter_width` is silently narrowed.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ColumnMetrics.EqualColumnsDescription
/// for full documentation.
// MARK: - ColumnMetricsEqualColumnsDescriptionSchema
public struct ColumnMetricsEqualColumnsDescriptionSchema: Codable, Hashable, Equatable, Sendable {
    /// The number of columns. Validation: minimum value `1`, maximum value `10`.
    public var count: Int
    /// The width of the gutter between adjacent columns, the same between every pair, as a
    /// percentage of the width available for text inside the container (its width less its
    /// padding). It's only meaningful when `count` is greater than `1`; the default is 5%.
    /// Validation: minimum value `0`, maximum value `75`.
    public var gutterWidth: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ColumnMetricsEqualColumnsDescriptionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case count = "count"
        case gutterWidth = "gutter_width"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(count: Int, gutterWidth: Double?, presetIdentifier: String?, typeIdentifier: ColumnMetricsEqualColumnsDescriptionSchemaTypeIdentifier?, version: String?) {
        self.count = count
        self.gutterWidth = gutterWidth
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ColumnMetricsEqualColumnsDescriptionSchema convenience initializers and mutators

public extension ColumnMetricsEqualColumnsDescriptionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ColumnMetricsEqualColumnsDescriptionSchema.self, from: data)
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
        count: Int? = nil,
        gutterWidth: Double?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ColumnMetricsEqualColumnsDescriptionSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ColumnMetricsEqualColumnsDescriptionSchema {
        return ColumnMetricsEqualColumnsDescriptionSchema(
            count: count ?? self.count,
            gutterWidth: gutterWidth ?? self.gutterWidth,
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
