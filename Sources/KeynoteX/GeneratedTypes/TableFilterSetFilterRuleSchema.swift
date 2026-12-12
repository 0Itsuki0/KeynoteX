import Foundation

/// A single predicate evaluated against a row's value in the enclosing filter's column.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.FilterSet.Filter.Rule
/// for full documentation.
// MARK: - TableFilterSetFilterRuleSchema
public struct TableFilterSetFilterRuleSchema: Codable, Hashable, Equatable, Sendable {
    /// The predicate evaluated against the row's value in the enclosing filter's column. It can
    /// use any predicate type, including filter-specific cases such as `in_list` and
    /// `duplicates`.
    @Indirect public var predicate: TablePredicateSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableFilterSetFilterRuleSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case predicate = "predicate"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(predicate: TablePredicateSchema, presetIdentifier: String?, typeIdentifier: TableFilterSetFilterRuleSchemaTypeIdentifier?, version: String?) {
        self.predicate = predicate
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableFilterSetFilterRuleSchema convenience initializers and mutators

public extension TableFilterSetFilterRuleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableFilterSetFilterRuleSchema.self, from: data)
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
        predicate: TablePredicateSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableFilterSetFilterRuleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableFilterSetFilterRuleSchema {
        return TableFilterSetFilterRuleSchema(
            predicate: predicate ?? self.predicate,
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
