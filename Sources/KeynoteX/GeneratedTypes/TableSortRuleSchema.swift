import Foundation

/// A single sort key.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Sort.Rule for
/// full documentation.
// MARK: - TableSortRuleSchema
public struct TableSortRuleSchema: Codable, Hashable, Equatable, Sendable {
    /// The stable identifier of the column the rule sorts by. It matches a
    /// `Table.ColumnHeader.column_identifier`.
    public var columnIdentifier: String
    /// The sort direction for this key.
    public var direction: TableSortRuleDirectionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableSortRuleSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case columnIdentifier = "column_identifier"
        case direction = "direction"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(columnIdentifier: String, direction: TableSortRuleDirectionSchema?, presetIdentifier: String?, typeIdentifier: TableSortRuleSchemaTypeIdentifier?, version: String?) {
        self.columnIdentifier = columnIdentifier
        self.direction = direction
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableSortRuleSchema convenience initializers and mutators

public extension TableSortRuleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableSortRuleSchema.self, from: data)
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
        direction: TableSortRuleDirectionSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableSortRuleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableSortRuleSchema {
        return TableSortRuleSchema(
            columnIdentifier: columnIdentifier ?? self.columnIdentifier,
            direction: direction ?? self.direction,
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
