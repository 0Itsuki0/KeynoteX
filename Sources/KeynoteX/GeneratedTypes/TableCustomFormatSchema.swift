import Foundation

/// A user-defined format for a cell.
///
/// A custom format has a format pattern string and optional conditional rules that switch
/// the pattern based on the cell's value. It's used when `Table.CellFormat.format_type` is
/// `custom`. Custom formats are stored in `Table.custom_formats`, and individual cells refer
/// to one through `cell_format.custom_format_identifier`, so a single definition can be
/// reused by many cells.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CustomFormat for
/// full documentation.
// MARK: - TableCustomFormatSchema
public struct TableCustomFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The conditional rules that swap in a different format string when the cell value meets a
    /// threshold condition, for example, to format negative values differently from positive
    /// ones. They're used only when `format_type` is `number`.
    public var conditions: [TableCustomFormatCustomFormatConditionSchema]?
    /// The name of the custom format as shown in Keynote's Data Format pop-up menu (for example,
    /// `My Sales Format`). It's optional and purely cosmetic.
    public var formatName: String?
    /// The format pattern, whose syntax depends on `format_type`. Number formats use placeholder
    /// tokens such as `#,###.00` or `#,###K`, date and time formats use Unicode date patterns
    /// such as `MMM d, yyyy`, and text formats use `@` as the value placeholder.
    public var formatString: String
    /// The kind of value the format applies to. It determines how `format_string` is interpreted
    /// and which other properties are used.
    public var formatType: TableCustomFormatCustomFormatTypeSchema?
    /// The unique identifier of the custom format. Cells refer to it through
    /// `Table.CellFormat.custom_format_identifier`.
    public var identifier: String
    /// The parsed details of `format_string`, such as placeholder counts and the scale factor,
    /// used to render numeric custom formats. It's used only when `format_type` is `number`.
    @Indirect public var numberFormatData: TableCustomFormatNumberFormatDataSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCustomFormatSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case conditions = "conditions"
        case formatName = "format_name"
        case formatString = "format_string"
        case formatType = "format_type"
        case identifier = "identifier"
        case numberFormatData = "number_format_data"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(conditions: [TableCustomFormatCustomFormatConditionSchema]?, formatName: String?, formatString: String, formatType: TableCustomFormatCustomFormatTypeSchema?, identifier: String, numberFormatData: TableCustomFormatNumberFormatDataSchema?, presetIdentifier: String?, typeIdentifier: TableCustomFormatSchemaTypeIdentifier?, version: String?) {
        self.conditions = conditions
        self.formatName = formatName
        self.formatString = formatString
        self.formatType = formatType
        self.identifier = identifier
        self.numberFormatData = numberFormatData
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCustomFormatSchema convenience initializers and mutators

public extension TableCustomFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCustomFormatSchema.self, from: data)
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
        conditions: [TableCustomFormatCustomFormatConditionSchema]?? = nil,
        formatName: String?? = nil,
        formatString: String? = nil,
        formatType: TableCustomFormatCustomFormatTypeSchema?? = nil,
        identifier: String? = nil,
        numberFormatData: TableCustomFormatNumberFormatDataSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCustomFormatSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCustomFormatSchema {
        return TableCustomFormatSchema(
            conditions: conditions ?? self.conditions,
            formatName: formatName ?? self.formatName,
            formatString: formatString ?? self.formatString,
            formatType: formatType ?? self.formatType,
            identifier: identifier ?? self.identifier,
            numberFormatData: numberFormatData ?? self.numberFormatData,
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
