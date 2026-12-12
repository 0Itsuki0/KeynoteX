import Foundation

/// The options for the `boolean` format type (the strings to display for true and false).
///
/// Options for Boolean formatting, including the strings shown in place of true and false.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.BoolFormat
/// for full documentation.
// MARK: - TableCellFormatBoolFormatSchema
public struct TableCellFormatBoolFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The string displayed when the cell value is false (for example, `FALSE`, `No`, or `✗`).
    /// It's only read when the cell's `format_type` is `boolean`.
    public var falseString: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The string displayed when the cell value is true (for example, `TRUE`, `Yes`, or `✓`).
    /// It's only read when the cell's `format_type` is `boolean`.
    public var trueString: String
    public var typeIdentifier: TableCellFormatBoolFormatSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case falseString = "false_string"
        case presetIdentifier = "preset_identifier"
        case trueString = "true_string"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(falseString: String, presetIdentifier: String?, trueString: String, typeIdentifier: TableCellFormatBoolFormatSchemaTypeIdentifier?, version: String?) {
        self.falseString = falseString
        self.presetIdentifier = presetIdentifier
        self.trueString = trueString
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormatBoolFormatSchema convenience initializers and mutators

public extension TableCellFormatBoolFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatBoolFormatSchema.self, from: data)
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
        falseString: String? = nil,
        presetIdentifier: String?? = nil,
        trueString: String? = nil,
        typeIdentifier: TableCellFormatBoolFormatSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormatBoolFormatSchema {
        return TableCellFormatBoolFormatSchema(
            falseString: falseString ?? self.falseString,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            trueString: trueString ?? self.trueString,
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
