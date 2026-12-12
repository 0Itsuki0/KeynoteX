import Foundation

/// The group that a pivot table's group-label column stands for.
///
/// It's reserved for pivot tables, which version 1.0 doesn't support. A column whose kind is
/// `group_label` carries it. It identifies the row in the source data being grouped on and
/// the group the column represents.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ColumnHeader.GroupLabel
/// for full documentation.
// MARK: - TableColumnHeaderGroupLabelSchema
public struct TableColumnHeaderGroupLabelSchema: Codable, Hashable, Equatable, Sendable {
    /// The raw lookup key for this group (for example, `West`). It's distinct from any formatted
    /// display string in the column header cell: the formatted form is in the corresponding
    /// cells, and this is the key used for grouping and sorting, and it identifies the group.
    public var groupValue: String
    /// The stable `Table.Row.row_identifier` of the row in `transformation.base_table.content`
    /// whose value drives this grouping along the column axis.
    public var groupingRowIdentifier: String
    /// Whether this group is collapsed.
    public var isCollapsed: Bool?
    /// The zero-based nesting depth among the column-axis groupings. A value of `0` is the
    /// outermost grouping, and deeper levels nest inside it.
    public var nestingLevel: Int?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableColumnHeaderGroupLabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case groupValue = "group_value"
        case groupingRowIdentifier = "grouping_row_identifier"
        case isCollapsed = "is_collapsed"
        case nestingLevel = "nesting_level"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(groupValue: String, groupingRowIdentifier: String, isCollapsed: Bool?, nestingLevel: Int?, presetIdentifier: String?, typeIdentifier: TableColumnHeaderGroupLabelSchemaTypeIdentifier?, version: String?) {
        self.groupValue = groupValue
        self.groupingRowIdentifier = groupingRowIdentifier
        self.isCollapsed = isCollapsed
        self.nestingLevel = nestingLevel
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableColumnHeaderGroupLabelSchema convenience initializers and mutators

public extension TableColumnHeaderGroupLabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableColumnHeaderGroupLabelSchema.self, from: data)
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
        groupValue: String? = nil,
        groupingRowIdentifier: String? = nil,
        isCollapsed: Bool?? = nil,
        nestingLevel: Int?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableColumnHeaderGroupLabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableColumnHeaderGroupLabelSchema {
        return TableColumnHeaderGroupLabelSchema(
            groupValue: groupValue ?? self.groupValue,
            groupingRowIdentifier: groupingRowIdentifier ?? self.groupingRowIdentifier,
            isCollapsed: isCollapsed ?? self.isCollapsed,
            nestingLevel: nestingLevel ?? self.nestingLevel,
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
