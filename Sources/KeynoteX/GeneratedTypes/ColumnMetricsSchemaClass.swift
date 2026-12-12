import Foundation

/// All the columns are the same width, and so are all the gutters.
///
/// Each of the column and gutter widths is specified.
// MARK: - ColumnMetricsSchemaClass
public struct ColumnMetricsSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var equal: ColumnMetricsEqualColumnsDescriptionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ColumnsTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var unequal: ColumnMetricsUnequalColumnsDescriptionSchema?

    public enum CodingKeys: String, CodingKey {
        case equal = "equal"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case unequal = "unequal"
    }

    public init(equal: ColumnMetricsEqualColumnsDescriptionSchema?, presetIdentifier: String?, typeIdentifier: ColumnsTypeIdentifier?, version: String?, unequal: ColumnMetricsUnequalColumnsDescriptionSchema?) {
        self.equal = equal
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.unequal = unequal
    }
}

// MARK: ColumnMetricsSchemaClass convenience initializers and mutators

public extension ColumnMetricsSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ColumnMetricsSchemaClass.self, from: data)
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
        equal: ColumnMetricsEqualColumnsDescriptionSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ColumnsTypeIdentifier?? = nil,
        version: String?? = nil,
        unequal: ColumnMetricsUnequalColumnsDescriptionSchema?? = nil
    ) -> ColumnMetricsSchemaClass {
        return ColumnMetricsSchemaClass(
            equal: equal ?? self.equal,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            unequal: unequal ?? self.unequal
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
