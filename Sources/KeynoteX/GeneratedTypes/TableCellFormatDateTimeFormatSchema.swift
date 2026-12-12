import Foundation

/// The date and time format of the label, used when `label_format_type` is `date_time`. An
/// empty format string is treated as no format at all and isn't preserved.
///
/// Options for date and time formatting.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.DateTimeFormat
/// for full documentation.
///
/// The options for the `date_time` format type (its format string).
// MARK: - TableCellFormatDateTimeFormatSchema
public struct TableCellFormatDateTimeFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The date and time format pattern, in Unicode date format (for example, `MMM d, yyyy h:mm
    /// a`).
    public var formatString: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCellFormatDateTimeFormatSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case formatString = "format_string"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(formatString: String, presetIdentifier: String?, typeIdentifier: TableCellFormatDateTimeFormatSchemaTypeIdentifier?, version: String?) {
        self.formatString = formatString
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormatDateTimeFormatSchema convenience initializers and mutators

public extension TableCellFormatDateTimeFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatDateTimeFormatSchema.self, from: data)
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
        formatString: String? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormatDateTimeFormatSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormatDateTimeFormatSchema {
        return TableCellFormatDateTimeFormatSchema(
            formatString: formatString ?? self.formatString,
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
