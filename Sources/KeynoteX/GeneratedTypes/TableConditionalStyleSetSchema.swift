import Foundation

/// A shared set of conditional highlighting rules that multiple cells can reference.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ConditionalStyleSet
/// for full documentation.
// MARK: - TableConditionalStyleSetSchema
public struct TableConditionalStyleSetSchema: Codable, Hashable, Equatable, Sendable {
    /// The unique identifier of the conditional style set.
    public var identifier: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The ordered list of conditional highlighting rules, with a maximum of 15. The first rule
    /// whose predicate is true for the cell is applied, and the rules after it aren't.
    public var rules: [TableConditionalStyleSetRuleSchema]
    public var typeIdentifier: TableConditionalStyleSetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case identifier = "identifier"
        case presetIdentifier = "preset_identifier"
        case rules = "rules"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(identifier: String, presetIdentifier: String?, rules: [TableConditionalStyleSetRuleSchema], typeIdentifier: TableConditionalStyleSetSchemaTypeIdentifier?, version: String?) {
        self.identifier = identifier
        self.presetIdentifier = presetIdentifier
        self.rules = rules
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableConditionalStyleSetSchema convenience initializers and mutators

public extension TableConditionalStyleSetSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableConditionalStyleSetSchema.self, from: data)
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
        identifier: String? = nil,
        presetIdentifier: String?? = nil,
        rules: [TableConditionalStyleSetRuleSchema]? = nil,
        typeIdentifier: TableConditionalStyleSetSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableConditionalStyleSetSchema {
        return TableConditionalStyleSetSchema(
            identifier: identifier ?? self.identifier,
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
