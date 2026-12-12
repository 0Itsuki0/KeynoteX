import Foundation

/// The default data format (such as number, currency, or date) for body cells in the column.
/// Header and footer rows aren't affected. `Table.Cell.cell_format` overrides it for an
/// individual cell.
///
/// The display format of a cell's value.
///
/// `format_type` selects the kind of format, and the matching sub-format property
/// (`number_format`, `currency_format`, and so on) holds the options for that kind.
/// Sub-formats for a different kind are ignored.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat for
/// full documentation.
///
/// The cell's value-formatting override. If it's set, it overrides the column-level default
/// in `Table.ColumnHeader.cell_format` for this cell only.
// MARK: - TableCellFormatSchema
public struct TableCellFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The options for the `base` format type (numeric base 2 through 36; for example, binary,
    /// octal, or hexadecimal).
    @Indirect public var baseFormat: TableCellFormatBaseFormatSchema?
    /// The options for the `boolean` format type (the strings to display for true and false).
    @Indirect public var boolFormat: TableCellFormatBoolFormatSchema?
    /// The options for the `currency` format type (such as the currency code and accounting
    /// style).
    @Indirect public var currencyFormat: TableCellFormatCurrencyFormatSchema?
    /// The identifier of a shared custom format, declared in `Table.custom_formats`, that
    /// applies to this cell. It's used only when `format_type` is `custom` and is ignored for
    /// built-in format types.
    public var customFormatIdentifier: String?
    /// The options for the `date_time` format type (its format string).
    @Indirect public var dateTimeFormat: TableCellFormatDateTimeFormatSchema?
    /// The options for the `duration` format type (its unit range and style).
    @Indirect public var durationFormat: TableCellFormatDurationFormatSchema?
    /// The kind of formatting to apply (such as number, currency, or date). It determines which
    /// sub-format property is read. Keynote doesn't write `automatic`: a cell set to Automatic
    /// is written with the format its value is displayed in, such as `number` or `date_time`,
    /// and opens set to that format rather than to Automatic, unless that format is `text`.
    public var formatType: TableCellFormatFormatTypeSchema?
    /// The options for the `fraction` format type (for example, display as halves, as eighths,
    /// or with an up-to-three-digit numerator).
    @Indirect public var fractionFormat: TableCellFormatFractionFormatSchema?
    /// The options for the `number`, `percentage`, and `scientific` format types.
    @Indirect public var numberFormat: TableCellFormatNumberFormatSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableCellFormatSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case baseFormat = "base_format"
        case boolFormat = "bool_format"
        case currencyFormat = "currency_format"
        case customFormatIdentifier = "custom_format_identifier"
        case dateTimeFormat = "date_time_format"
        case durationFormat = "duration_format"
        case formatType = "format_type"
        case fractionFormat = "fraction_format"
        case numberFormat = "number_format"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(baseFormat: TableCellFormatBaseFormatSchema?, boolFormat: TableCellFormatBoolFormatSchema?, currencyFormat: TableCellFormatCurrencyFormatSchema?, customFormatIdentifier: String?, dateTimeFormat: TableCellFormatDateTimeFormatSchema?, durationFormat: TableCellFormatDurationFormatSchema?, formatType: TableCellFormatFormatTypeSchema?, fractionFormat: TableCellFormatFractionFormatSchema?, numberFormat: TableCellFormatNumberFormatSchema?, presetIdentifier: String?, typeIdentifier: TableCellFormatSchemaTypeIdentifier?, version: String?) {
        self.baseFormat = baseFormat
        self.boolFormat = boolFormat
        self.currencyFormat = currencyFormat
        self.customFormatIdentifier = customFormatIdentifier
        self.dateTimeFormat = dateTimeFormat
        self.durationFormat = durationFormat
        self.formatType = formatType
        self.fractionFormat = fractionFormat
        self.numberFormat = numberFormat
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormatSchema convenience initializers and mutators

public extension TableCellFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatSchema.self, from: data)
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
        baseFormat: TableCellFormatBaseFormatSchema?? = nil,
        boolFormat: TableCellFormatBoolFormatSchema?? = nil,
        currencyFormat: TableCellFormatCurrencyFormatSchema?? = nil,
        customFormatIdentifier: String?? = nil,
        dateTimeFormat: TableCellFormatDateTimeFormatSchema?? = nil,
        durationFormat: TableCellFormatDurationFormatSchema?? = nil,
        formatType: TableCellFormatFormatTypeSchema?? = nil,
        fractionFormat: TableCellFormatFractionFormatSchema?? = nil,
        numberFormat: TableCellFormatNumberFormatSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormatSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormatSchema {
        return TableCellFormatSchema(
            baseFormat: baseFormat ?? self.baseFormat,
            boolFormat: boolFormat ?? self.boolFormat,
            currencyFormat: currencyFormat ?? self.currencyFormat,
            customFormatIdentifier: customFormatIdentifier ?? self.customFormatIdentifier,
            dateTimeFormat: dateTimeFormat ?? self.dateTimeFormat,
            durationFormat: durationFormat ?? self.durationFormat,
            formatType: formatType ?? self.formatType,
            fractionFormat: fractionFormat ?? self.fractionFormat,
            numberFormat: numberFormat ?? self.numberFormat,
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
