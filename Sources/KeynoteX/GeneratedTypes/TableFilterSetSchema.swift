import Foundation

/// The filter configuration applied to this table, grouped by column. When it's present,
/// rows whose `Table.Row.visibility_state` is `filtered` didn't pass the set.
///
/// The complete filter configuration for a table.
///
/// It holds the per-column filters and how they combine. Rows that don't pass the set stay
/// in `content`, with `Table.Row.visibility_state` set to `filtered`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.FilterSet for
/// full documentation.
// MARK: - TableFilterSetSchema
public struct TableFilterSetSchema: Codable, Hashable, Equatable, Sendable {
    /// The way the per-column `filters` combine to decide whether a row passes the set. With
    /// `and`, the row must pass every column's filter; with `or`, the row passes if it passes
    /// any one column's filter. Within a single column's filter, the rules are always combined
    /// with OR: a row passes that column's filter when any of its rules match.
    public var combineMode: TableFilterSetCombineModeSchema?
    /// The column filters, with at most one entry for each column. Each entry carries the rules
    /// that apply to its column. The order isn't significant.
    public var filters: [TableFilterSetFilterSchema]
    /// Whether the filter set is enabled. When it's `false`, the filter set is preserved but
    /// every row passes, and no row has `Table.Row.visibility_state` set to `filtered`.
    public var isEnabled: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableFilterSetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case combineMode = "combine_mode"
        case filters = "filters"
        case isEnabled = "is_enabled"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(combineMode: TableFilterSetCombineModeSchema?, filters: [TableFilterSetFilterSchema], isEnabled: Bool?, presetIdentifier: String?, typeIdentifier: TableFilterSetSchemaTypeIdentifier?, version: String?) {
        self.combineMode = combineMode
        self.filters = filters
        self.isEnabled = isEnabled
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableFilterSetSchema convenience initializers and mutators

public extension TableFilterSetSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableFilterSetSchema.self, from: data)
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
        combineMode: TableFilterSetCombineModeSchema?? = nil,
        filters: [TableFilterSetFilterSchema]? = nil,
        isEnabled: Bool?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableFilterSetSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableFilterSetSchema {
        return TableFilterSetSchema(
            combineMode: combineMode ?? self.combineMode,
            filters: filters ?? self.filters,
            isEnabled: isEnabled ?? self.isEnabled,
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
