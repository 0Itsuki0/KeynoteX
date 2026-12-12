import Foundation

/// The formula that produces the cell's value. If it's present, `value` and
/// `unformatted_value` contain the most recently computed result of evaluating the formula.
///
/// The form in which a cell's formula is carried.
///
/// The `display_string` form is the one to write: it's the only one a reader resolves in
/// version 1.0. An `id_based` formula is accepted, but its references aren't substituted
/// into the expression, so it reaches the reader with its placeholder tokens intact.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell.Formula for
/// full documentation.
///
/// Formula text in A1 notation.
///
/// Keynote writes this text in A1 notation, for example, `=SUM(A1:A10)`, `=B$1*$C2`, where
/// coordinates count from the table's top-left cell, header rows and columns included, and
/// `$` pins a row or column. A reference into another table is prefixed with that table's
/// name (`Table 2::A1`). Keynote writes function names and the argument and decimal
/// separators, among other things, in the presentation's language and region, and reads them
/// in the language and region the presentation opens with, usually the device's; English
/// function names are also accepted. A formula that doesn't parse is dropped without a
/// warning and the cell keeps the value given for it, while one that names an unknown
/// function is kept and the cell shows an error.
///
/// A formula expression whose cell references are carried separately as row and column
/// IDs.
///
/// This expression means they survive insertions and deletions of rows or columns. A reader
/// in version 1.0 leaves the expression's placeholder tokens unsubstituted, so a formula
/// written this way arrives with the tokens still in place.
// MARK: - TableCellFormulaSchema
public struct TableCellFormulaSchema: Codable, Hashable, Equatable, Sendable {
    public var displayString: String?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCellFormulaSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var idBased: TableCellFormulaIDBasedFormulaSchema?

    public enum CodingKeys: String, CodingKey {
        case displayString = "display_string"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case idBased = "id_based"
    }

    public init(displayString: String?, presetIdentifier: String?, typeIdentifier: TableCellFormulaSchemaTypeIdentifier?, version: String?, idBased: TableCellFormulaIDBasedFormulaSchema?) {
        self.displayString = displayString
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.idBased = idBased
    }
}

// MARK: TableCellFormulaSchema convenience initializers and mutators

public extension TableCellFormulaSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormulaSchema.self, from: data)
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
        displayString: String?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormulaSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        idBased: TableCellFormulaIDBasedFormulaSchema?? = nil
    ) -> TableCellFormulaSchema {
        return TableCellFormulaSchema(
            displayString: displayString ?? self.displayString,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            idBased: idBased ?? self.idBased
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
