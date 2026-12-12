import Foundation

/// The structural shape of this table, reserved for categorized and pivot tables, which
/// version 1.0 doesn't support. Without it, the table is a plain grid of rows and columns,
/// which may still have `filter_set` or `sort`.
///
/// The structural transformation of a table.
///
/// It's reserved for categorized and pivot tables, which version 1.0 doesn't support.
/// `filter_set` and `sort` are separate settings, and apply to a plain table without it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.TransformationInfo.Structure
/// for full documentation.
///
/// A categorized table, which version 1.0 doesn't support.
///
/// `CategoryRules` is reserved to describe how its rows are grouped.
///
/// A pivot table, which version 1.0 doesn't support.
///
/// `PivotRules` is reserved to describe its row, column, and value axes.
// MARK: - TableTransformationInfoStructureSchema
public struct TableTransformationInfoStructureSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var categorized: TableCategoryRulesSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableTransformationInfoStructureSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var pivot: TablePivotRulesSchema?

    public enum CodingKeys: String, CodingKey {
        case categorized = "categorized"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case pivot = "pivot"
    }

    public init(categorized: TableCategoryRulesSchema?, presetIdentifier: String?, typeIdentifier: TableTransformationInfoStructureSchemaTypeIdentifier?, version: String?, pivot: TablePivotRulesSchema?) {
        self.categorized = categorized
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.pivot = pivot
    }
}

// MARK: TableTransformationInfoStructureSchema convenience initializers and mutators

public extension TableTransformationInfoStructureSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableTransformationInfoStructureSchema.self, from: data)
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
        categorized: TableCategoryRulesSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableTransformationInfoStructureSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        pivot: TablePivotRulesSchema?? = nil
    ) -> TableTransformationInfoStructureSchema {
        return TableTransformationInfoStructureSchema(
            categorized: categorized ?? self.categorized,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            pivot: pivot ?? self.pivot
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
