import Foundation

/// The cell's typed underlying value (`number`, `text`, `date`, `boolean`, or `rich_text`),
/// which lets a reader recover the value's type when `value` is only the formatted string.
/// It's absent when the value has no typed form: a formula that evaluated to an error
/// arrives with `formula` set and an empty `value`, so an absent typed value doesn't mean
/// the cell is empty.
///
/// The unformatted value of a cell, which can be one of several data types.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell.UnformattedValue
/// for full documentation.
///
/// A Boolean value of true or false.
///
/// A date value, a time value, or both.
///
/// A numeric value that's an integer or decimal.
///
/// The cell's `value` property carries the formatted string. A duration cell's number is a
/// count of seconds, so check `cell_format` before using it in arithmetic.
///
/// Rich text with styling, such as paragraph and character styles.
///
/// A plain text value with no styling.
///
/// For styled text, use `rich_text` instead.
// MARK: - TableCellUnformattedValueSchema
public struct TableCellUnformattedValueSchema: Codable, Hashable, Equatable, Sendable {
    public var boolean: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCellUnformattedValueSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var date: TableDateSchema?
    public var number: Double?
    @Indirect public var richText: TextSchema?
    public var text: String?

    public enum CodingKeys: String, CodingKey {
        case boolean = "boolean"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case date = "date"
        case number = "number"
        case richText = "rich_text"
        case text = "text"
    }

    public init(boolean: Bool?, presetIdentifier: String?, typeIdentifier: TableCellUnformattedValueSchemaTypeIdentifier?, version: String?, date: TableDateSchema?, number: Double?, richText: TextSchema?, text: String?) {
        self.boolean = boolean
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.date = date
        self.number = number
        self.richText = richText
        self.text = text
    }
}

// MARK: TableCellUnformattedValueSchema convenience initializers and mutators

public extension TableCellUnformattedValueSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellUnformattedValueSchema.self, from: data)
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
        boolean: Bool?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellUnformattedValueSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        date: TableDateSchema?? = nil,
        number: Double?? = nil,
        richText: TextSchema?? = nil,
        text: String?? = nil
    ) -> TableCellUnformattedValueSchema {
        return TableCellUnformattedValueSchema(
            boolean: boolean ?? self.boolean,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            date: date ?? self.date,
            number: number ?? self.number,
            richText: richText ?? self.richText,
            text: text ?? self.text
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
