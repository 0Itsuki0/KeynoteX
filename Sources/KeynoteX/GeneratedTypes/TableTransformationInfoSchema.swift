import Foundation

/// The filter and sort rules applied to this table, in `filter_set` and `sort`; `content`
/// holds the result.
///
/// Information about how the reader derives a table.
///
/// In version 1.0, it holds the filter and sort rules applied to the table, in `filter_set`
/// and `sort`, and the table's `content` holds the result. `base_table` and `structure` are
/// reserved for categorized and pivot tables, which version 1.0 doesn't support.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.TransformationInfo
/// for full documentation.
// MARK: - TableTransformationInfoSchema
public struct TableTransformationInfoSchema: Codable, Hashable, Equatable, Sendable {
    /// The source data this table was derived from. It's reserved for categorized and pivot
    /// tables, which version 1.0 doesn't support. Its rows and columns carry their own
    /// identifiers, independent of the ones this table's `content`, `column_headers`, and
    /// `merges` use.
    @Indirect public var baseTable: TableSchema?
    /// The filter configuration applied to this table, grouped by column. When it's present,
    /// rows whose `Table.Row.visibility_state` is `filtered` didn't pass the set.
    @Indirect public var filterSet: TableFilterSetSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The sort rules applied to this table, independent of `filter_set`. The rows in `content`
    /// are already in sorted order.
    @Indirect public var sort: TableSortSchema?
    /// The structural shape of this table, reserved for categorized and pivot tables, which
    /// version 1.0 doesn't support. Without it, the table is a plain grid of rows and columns,
    /// which may still have `filter_set` or `sort`.
    @Indirect public var structure: TableTransformationInfoStructureSchema?
    public var typeIdentifier: TableTransformationInfoSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case baseTable = "base_table"
        case filterSet = "filter_set"
        case presetIdentifier = "preset_identifier"
        case sort = "sort"
        case structure = "structure"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(baseTable: TableSchema?, filterSet: TableFilterSetSchema?, presetIdentifier: String?, sort: TableSortSchema?, structure: TableTransformationInfoStructureSchema?, typeIdentifier: TableTransformationInfoSchemaTypeIdentifier?, version: String?) {
        self.baseTable = baseTable
        self.filterSet = filterSet
        self.presetIdentifier = presetIdentifier
        self.sort = sort
        self.structure = structure
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableTransformationInfoSchema convenience initializers and mutators

public extension TableTransformationInfoSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableTransformationInfoSchema.self, from: data)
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
        baseTable: TableSchema?? = nil,
        filterSet: TableFilterSetSchema?? = nil,
        presetIdentifier: String?? = nil,
        sort: TableSortSchema?? = nil,
        structure: TableTransformationInfoStructureSchema?? = nil,
        typeIdentifier: TableTransformationInfoSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableTransformationInfoSchema {
        return TableTransformationInfoSchema(
            baseTable: baseTable ?? self.baseTable,
            filterSet: filterSet ?? self.filterSet,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            sort: sort ?? self.sort,
            structure: structure ?? self.structure,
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
