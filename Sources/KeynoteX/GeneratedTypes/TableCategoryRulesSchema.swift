import Foundation

/// An empty object for a categorized table's rules, which version 1.0 doesn't support.
///
/// It's the value of the `Table.TransformationInfo.Structure.categorized` case, so that a
/// later version can describe the grouping columns, subtotal aggregations, and group-sort
/// settings. It has no properties yet.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CategoryRules
/// for full documentation.
// MARK: - TableCategoryRulesSchema
public struct TableCategoryRulesSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableCategoryRulesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, typeIdentifier: TableCategoryRulesSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCategoryRulesSchema convenience initializers and mutators

public extension TableCategoryRulesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCategoryRulesSchema.self, from: data)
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
        typeIdentifier: TableCategoryRulesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCategoryRulesSchema {
        return TableCategoryRulesSchema(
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
