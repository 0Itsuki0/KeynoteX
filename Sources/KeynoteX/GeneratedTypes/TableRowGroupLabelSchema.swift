import Foundation

/// The group that a category header row, or a pivot table's row-axis group label, stands
/// for.
///
/// It's reserved for categorized and pivot tables, which version 1.0 doesn't support. A row
/// whose kind is `group_label` carries it. It identifies the column being grouped on and the
/// group the row represents.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Row.GroupLabel
/// for full documentation.
// MARK: - TableRowGroupLabelSchema
public struct TableRowGroupLabelSchema: Codable, Hashable, Equatable, Sendable {
    /// The raw lookup key for this group (for example, `West`). The formatted form is in the
    /// `value` of the row's first cell; this is the key used for grouping and sorting, and it
    /// identifies the group.
    public var groupValue: String
    /// The stable `Table.ColumnHeader.column_identifier` of the column in
    /// `transformation.base_table.column_headers` whose value drives this grouping.
    public var groupingColumnIdentifier: String
    /// Whether this group is collapsed.
    public var isCollapsed: Bool?
    /// The zero-based nesting depth among the row-axis groupings. A value of `0` is the
    /// outermost grouping, and deeper levels nest inside it.
    public var nestingLevel: Int?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableRowGroupLabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case groupValue = "group_value"
        case groupingColumnIdentifier = "grouping_column_identifier"
        case isCollapsed = "is_collapsed"
        case nestingLevel = "nesting_level"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(groupValue: String, groupingColumnIdentifier: String, isCollapsed: Bool?, nestingLevel: Int?, presetIdentifier: String?, typeIdentifier: TableRowGroupLabelSchemaTypeIdentifier?, version: String?) {
        self.groupValue = groupValue
        self.groupingColumnIdentifier = groupingColumnIdentifier
        self.isCollapsed = isCollapsed
        self.nestingLevel = nestingLevel
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableRowGroupLabelSchema convenience initializers and mutators

public extension TableRowGroupLabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableRowGroupLabelSchema.self, from: data)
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
        groupingColumnIdentifier: String? = nil,
        isCollapsed: Bool?? = nil,
        nestingLevel: Int?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableRowGroupLabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableRowGroupLabelSchema {
        return TableRowGroupLabelSchema(
            groupValue: groupValue ?? self.groupValue,
            groupingColumnIdentifier: groupingColumnIdentifier ?? self.groupingColumnIdentifier,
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
