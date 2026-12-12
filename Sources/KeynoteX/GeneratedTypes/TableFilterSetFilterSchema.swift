import Foundation

/// The filter for a single column.
///
/// It names the column being filtered and holds the ordered rules applied to its values. A
/// row passes the filter when at least one of `rules` matches; the rules within a
/// single-column filter are always combined with OR.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.FilterSet.Filter
/// for full documentation.
// MARK: - TableFilterSetFilterSchema
public struct TableFilterSetFilterSchema: Codable, Hashable, Equatable, Sendable {
    /// The stable identifier of the column whose values every rule in this filter is evaluated
    /// against. It matches a `Table.ColumnHeader.column_identifier`.
    public var columnIdentifier: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The ordered list of predicates applied to the column's values. A row passes this filter
    /// when at least one rule's predicate matches; within a single-column filter, rules are
    /// implicitly combined with OR.
    public var rules: [TableFilterSetFilterRuleSchema]
    public var typeIdentifier: TableFilterSetFilterSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case columnIdentifier = "column_identifier"
        case presetIdentifier = "preset_identifier"
        case rules = "rules"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(columnIdentifier: String, presetIdentifier: String?, rules: [TableFilterSetFilterRuleSchema], typeIdentifier: TableFilterSetFilterSchemaTypeIdentifier?, version: String?) {
        self.columnIdentifier = columnIdentifier
        self.presetIdentifier = presetIdentifier
        self.rules = rules
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableFilterSetFilterSchema convenience initializers and mutators

public extension TableFilterSetFilterSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableFilterSetFilterSchema.self, from: data)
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
        columnIdentifier: String? = nil,
        presetIdentifier: String?? = nil,
        rules: [TableFilterSetFilterRuleSchema]? = nil,
        typeIdentifier: TableFilterSetFilterSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableFilterSetFilterSchema {
        return TableFilterSetFilterSchema(
            columnIdentifier: columnIdentifier ?? self.columnIdentifier,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rules: rules ?? self.rules,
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
