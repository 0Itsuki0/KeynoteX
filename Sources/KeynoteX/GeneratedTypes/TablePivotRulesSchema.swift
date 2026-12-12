import Foundation

/// A placeholder for a pivot table's rules, which version 1.0 doesn't support.
///
/// It's the value of `Table.TransformationInfo.Structure.pivot`, so that a later version can
/// describe how rows, columns, and values map to the pivot's row axis, column axis, and
/// value cells. It has no properties yet.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.PivotRules for
/// full documentation.
// MARK: - TablePivotRulesSchema
public struct TablePivotRulesSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TablePivotRulesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, typeIdentifier: TablePivotRulesSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TablePivotRulesSchema convenience initializers and mutators

public extension TablePivotRulesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TablePivotRulesSchema.self, from: data)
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
        typeIdentifier: TablePivotRulesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TablePivotRulesSchema {
        return TablePivotRulesSchema(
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
