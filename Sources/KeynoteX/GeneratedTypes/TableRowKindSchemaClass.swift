import Foundation

/// A category header row, or a pivot table's row-axis group label; version 1.0 supports
/// neither. Its `GroupLabel` value identifies the grouping column and the group the row
/// represents.
// MARK: - TableRowKindSchemaClass
public struct TableRowKindSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var groupLabel: TableRowGroupLabelSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableRowKindSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case groupLabel = "group_label"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(groupLabel: TableRowGroupLabelSchema, presetIdentifier: String?, typeIdentifier: TableRowKindSchemaTypeIdentifier?, version: String?) {
        self.groupLabel = groupLabel
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableRowKindSchemaClass convenience initializers and mutators

public extension TableRowKindSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableRowKindSchemaClass.self, from: data)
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
        groupLabel: TableRowGroupLabelSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableRowKindSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableRowKindSchemaClass {
        return TableRowKindSchemaClass(
            groupLabel: groupLabel ?? self.groupLabel,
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
