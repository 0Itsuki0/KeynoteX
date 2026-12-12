import Foundation

/// The currency code, accounting style, decimal places, negative-number style, and thousands
/// separator of the label, used when `label_format_type` is `currency`. It takes the place
/// of `label_number_format` for currency labels, and it's what preserves the currency code;
/// a prefix or suffix and a custom format string aren't preserved.
///
/// Options for currency formatting.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.CurrencyFormat
/// for full documentation.
///
/// The options for the `currency` format type (such as the currency code and accounting
/// style).
// MARK: - TableCellFormatCurrencyFormatSchema
public struct TableCellFormatCurrencyFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether to use accounting style: currency symbol left-aligned and negative values in
    /// parentheses.
    public var accountingStyle: Bool?
    /// The ISO 4217 currency code (for example, `USD`, `EUR`, or `JPY`) that determines the
    /// symbol shown.
    public var currencyCode: String?
    /// The number of decimal places to display, `0` through 30; a negative value is treated as
    /// zero rather than rejected. The value 253 means automatic (as many decimal places as the
    /// value needs) rather than a digit count.
    public var decimalPlaces: Int?
    /// The display style for negative amounts.
    public var negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TableCellFormatCurrencyFormatSchemaTypeIdentifier?
    /// Whether to insert a thousands separator (for example, $1,234,567.00).
    public var useThousandsSeparator: Bool?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case accountingStyle = "accounting_style"
        case currencyCode = "currency_code"
        case decimalPlaces = "decimal_places"
        case negativeNumberStyle = "negative_number_style"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case useThousandsSeparator = "use_thousands_separator"
        case version = "version"
    }

    public init(accountingStyle: Bool?, currencyCode: String?, decimalPlaces: Int?, negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?, presetIdentifier: String?, typeIdentifier: TableCellFormatCurrencyFormatSchemaTypeIdentifier?, useThousandsSeparator: Bool?, version: String?) {
        self.accountingStyle = accountingStyle
        self.currencyCode = currencyCode
        self.decimalPlaces = decimalPlaces
        self.negativeNumberStyle = negativeNumberStyle
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.useThousandsSeparator = useThousandsSeparator
        self.version = version
    }
}

// MARK: TableCellFormatCurrencyFormatSchema convenience initializers and mutators

public extension TableCellFormatCurrencyFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatCurrencyFormatSchema.self, from: data)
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
        accountingStyle: Bool?? = nil,
        currencyCode: String?? = nil,
        decimalPlaces: Int?? = nil,
        negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormatCurrencyFormatSchemaTypeIdentifier?? = nil,
        useThousandsSeparator: Bool?? = nil,
        version: String?? = nil
    ) -> TableCellFormatCurrencyFormatSchema {
        return TableCellFormatCurrencyFormatSchema(
            accountingStyle: accountingStyle ?? self.accountingStyle,
            currencyCode: currencyCode ?? self.currencyCode,
            decimalPlaces: decimalPlaces ?? self.decimalPlaces,
            negativeNumberStyle: negativeNumberStyle ?? self.negativeNumberStyle,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            useThousandsSeparator: useThousandsSeparator ?? self.useThousandsSeparator,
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
