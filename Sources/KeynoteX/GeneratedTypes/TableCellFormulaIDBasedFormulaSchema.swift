import Foundation

/// A formula whose cell references are stored separately, by row and column ID.
///
/// Because they're stored by ID, the references survive insertions and deletions of rows or
/// columns.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell.Formula.IdBasedFormula
/// for full documentation.
// MARK: - TableCellFormulaIDBasedFormulaSchema
public struct TableCellFormulaIDBasedFormulaSchema: Codable, Hashable, Equatable, Sendable {
    /// The formula expression, with placeholder tokens in place of cell references. Placeholders
    /// have the form `{refN}`, zero-indexed. For example, in `=SUM({ref0}) + {ref1}`, `{ref0}`
    /// resolves to the range carried by `references[0]` and `{ref1}` to `references[1]`.
    public var expression: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The cell references used by the expression, one entry for each placeholder. Their order
    /// must match the `{refN}` indices in `expression`.
    public var references: [TableCellFormulaCellReferenceSchema]?
    public var typeIdentifier: TableCellFormulaIDBasedFormulaSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case expression = "expression"
        case presetIdentifier = "preset_identifier"
        case references = "references"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(expression: String, presetIdentifier: String?, references: [TableCellFormulaCellReferenceSchema]?, typeIdentifier: TableCellFormulaIDBasedFormulaSchemaTypeIdentifier?, version: String?) {
        self.expression = expression
        self.presetIdentifier = presetIdentifier
        self.references = references
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormulaIDBasedFormulaSchema convenience initializers and mutators

public extension TableCellFormulaIDBasedFormulaSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormulaIDBasedFormulaSchema.self, from: data)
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
        expression: String? = nil,
        presetIdentifier: String?? = nil,
        references: [TableCellFormulaCellReferenceSchema]?? = nil,
        typeIdentifier: TableCellFormulaIDBasedFormulaSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormulaIDBasedFormulaSchema {
        return TableCellFormulaIDBasedFormulaSchema(
            expression: expression ?? self.expression,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            references: references ?? self.references,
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
