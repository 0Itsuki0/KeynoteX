import Foundation

/// The sort rules applied to this table, independent of `filter_set`. The rows in `content`
/// are already in sorted order.
///
/// The sort rules that the reader applies to the rows of a table's content.
///
/// Those rows are already in sorted order. Header and footer rows are never sorted,
/// regardless of `scope`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Sort for full
/// documentation.
// MARK: - TableSortSchema
public struct TableSortSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The ordered list of sort rules. A rule's position in the array determines its precedence:
    /// index `0` is the primary sort key, index `1` is the tiebreaker, and so on.
    public var rules: [TableSortRuleSchema]
    /// The scope the user originally configured the sort with. It affects how the sort is
    /// applied if it's run again. It doesn't change the rendered `content`, which is already in
    /// sorted order.
    public var scope: TableSortScopeSchema?
    public var typeIdentifier: TableSortSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case rules = "rules"
        case scope = "scope"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, rules: [TableSortRuleSchema], scope: TableSortScopeSchema?, typeIdentifier: TableSortSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.rules = rules
        self.scope = scope
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableSortSchema convenience initializers and mutators

public extension TableSortSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableSortSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        rules: [TableSortRuleSchema]? = nil,
        scope: TableSortScopeSchema?? = nil,
        typeIdentifier: TableSortSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableSortSchema {
        return TableSortSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            rules: rules ?? self.rules,
            scope: scope ?? self.scope,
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
