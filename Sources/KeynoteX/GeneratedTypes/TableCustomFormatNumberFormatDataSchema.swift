import Foundation

/// The precomputed parse details of `format_string`, used at render time when this condition
/// is active. See `Table.CustomFormat.NumberFormatData`.
///
/// Details that the reader precomputes from a custom number format's format string.
///
/// They include placeholder counts, padding widths, the scale factor, and currency and
/// separator settings, and they let a reader render the format without having to re-parse
/// the `format_string`. They're shared between `Table.CustomFormat` and
/// `Table.CustomFormat.CustomFormatCondition`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CustomFormat.NumberFormatData
/// for full documentation.
///
/// The parsed details of `format_string`, such as placeholder counts and the scale factor,
/// used to render numeric custom formats. It's used only when `format_type` is `number`.
// MARK: - TableCustomFormatNumberFormatDataSchema
public struct TableCustomFormatNumberFormatDataSchema: Codable, Hashable, Equatable, Sendable {
    /// The ISO 4217 currency code, such as `USD` or `EUR`, when the `format_string` contains a
    /// currency symbol token. It determines the symbol that's shown.
    public var currencyCode: String?
    /// The number of decimal-side digit placeholders in the format string, which is the count of
    /// `0`, `#`, and `?` characters after the decimal point.
    public var decimalWidth: Int?
    /// Whether the `format_string` includes at least one integer-side digit placeholder (`0`,
    /// `#`, or `?` before the decimal point).
    public var formatContainsIntegerToken: Bool?
    /// The fraction display granularity. It's set only when the `format_string` includes a
    /// fraction token such as `# ?/?`.
    public var fractionAccuracy: TableCellFormatFractionFormatAccuracySchema?
    /// The position of the rightmost digit placeholder, counted from the right of the
    /// `format_string`. It's used to locate where digits stop and trailing literal text begins.
    public var indexFromRightOfLastDigitPlaceholder: Int?
    /// The digit positions at which each `interstitial_strings` entry is inserted. It parallels
    /// `interstitial_strings`, so their length and order must match.
    public var interstitialStringInsertionIndexes: [Int]?
    /// The literal text fragments embedded in the format string between digit placeholders (for
    /// example, the `,`, the `K`, or any quoted text). They're indexed against
    /// `interstitial_string_insertion_indexes`.
    public var interstitialStrings: [String]?
    /// Whether the format needs custom rendering rather than a standard number formatter (for
    /// fractions, space-padded placeholders, or interstitial literal strings).
    public var isComplexFormat: Bool?
    /// The minimum number of integer digits to render. A value with fewer digits is padded with
    /// zeros; for example, `0000` displays 42 as “0042”.
    public var minimumIntegerWidth: Int?
    /// The number of `#` placeholders after the decimal point, which suppress trailing zeros.
    public var numberOfHashDecimalPlaceholders: Int?
    /// The number of decimal-side digit placeholders that aren't space-padded (that is, `0` and
    /// `#` but not `?`).
    public var numberOfNonSpaceDecimalPlaceholderDigits: Int?
    /// The number of integer-side digit placeholders that aren't space-padded (that is, `0` and
    /// `#` but not `?`). It's used to decide which digit positions are filled and which are left
    /// blank.
    public var numberOfNonSpaceIntegerPlaceholderDigits: Int?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// Whether the `format_string` contains a fraction token, such as `?/?`, that must be
    /// replaced with a computed fraction at render time.
    public var requiresFractionReplacement: Bool?
    /// The multiplier applied to the value before it's rendered, used for unit-suffixed formats.
    /// For example, `#,###K` has a `scale_factor` of 0.001, so 1500 displays as “1.5K”, and a
    /// percentage uses 100. The default is 1.0, which means no scaling.
    public var scaleFactor: Double?
    /// Whether the `format_string` includes a thousands separator (typically a `,` between
    /// integer placeholders).
    public var showThousandsSeparator: Bool?
    /// The total number of decimal-side digit placeholders: `0`, `#`, and `?` combined.
    public var totalNumberOfDecimalPlaceholdersInFormat: Int?
    public var typeIdentifier: TableCustomFormatNumberFormatDataSchemaTypeIdentifier?
    /// Whether to render in accounting style: currency symbol left-aligned with padding,
    /// negative values in parentheses.
    public var useAccountingStyle: Bool?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case currencyCode = "currency_code"
        case decimalWidth = "decimal_width"
        case formatContainsIntegerToken = "format_contains_integer_token"
        case fractionAccuracy = "fraction_accuracy"
        case indexFromRightOfLastDigitPlaceholder = "index_from_right_of_last_digit_placeholder"
        case interstitialStringInsertionIndexes = "interstitial_string_insertion_indexes"
        case interstitialStrings = "interstitial_strings"
        case isComplexFormat = "is_complex_format"
        case minimumIntegerWidth = "minimum_integer_width"
        case numberOfHashDecimalPlaceholders = "number_of_hash_decimal_placeholders"
        case numberOfNonSpaceDecimalPlaceholderDigits = "number_of_non_space_decimal_placeholder_digits"
        case numberOfNonSpaceIntegerPlaceholderDigits = "number_of_non_space_integer_placeholder_digits"
        case presetIdentifier = "preset_identifier"
        case requiresFractionReplacement = "requires_fraction_replacement"
        case scaleFactor = "scale_factor"
        case showThousandsSeparator = "show_thousands_separator"
        case totalNumberOfDecimalPlaceholdersInFormat = "total_number_of_decimal_placeholders_in_format"
        case typeIdentifier = "type_identifier"
        case useAccountingStyle = "use_accounting_style"
        case version = "version"
    }

    public init(currencyCode: String?, decimalWidth: Int?, formatContainsIntegerToken: Bool?, fractionAccuracy: TableCellFormatFractionFormatAccuracySchema?, indexFromRightOfLastDigitPlaceholder: Int?, interstitialStringInsertionIndexes: [Int]?, interstitialStrings: [String]?, isComplexFormat: Bool?, minimumIntegerWidth: Int?, numberOfHashDecimalPlaceholders: Int?, numberOfNonSpaceDecimalPlaceholderDigits: Int?, numberOfNonSpaceIntegerPlaceholderDigits: Int?, presetIdentifier: String?, requiresFractionReplacement: Bool?, scaleFactor: Double?, showThousandsSeparator: Bool?, totalNumberOfDecimalPlaceholdersInFormat: Int?, typeIdentifier: TableCustomFormatNumberFormatDataSchemaTypeIdentifier?, useAccountingStyle: Bool?, version: String?) {
        self.currencyCode = currencyCode
        self.decimalWidth = decimalWidth
        self.formatContainsIntegerToken = formatContainsIntegerToken
        self.fractionAccuracy = fractionAccuracy
        self.indexFromRightOfLastDigitPlaceholder = indexFromRightOfLastDigitPlaceholder
        self.interstitialStringInsertionIndexes = interstitialStringInsertionIndexes
        self.interstitialStrings = interstitialStrings
        self.isComplexFormat = isComplexFormat
        self.minimumIntegerWidth = minimumIntegerWidth
        self.numberOfHashDecimalPlaceholders = numberOfHashDecimalPlaceholders
        self.numberOfNonSpaceDecimalPlaceholderDigits = numberOfNonSpaceDecimalPlaceholderDigits
        self.numberOfNonSpaceIntegerPlaceholderDigits = numberOfNonSpaceIntegerPlaceholderDigits
        self.presetIdentifier = presetIdentifier
        self.requiresFractionReplacement = requiresFractionReplacement
        self.scaleFactor = scaleFactor
        self.showThousandsSeparator = showThousandsSeparator
        self.totalNumberOfDecimalPlaceholdersInFormat = totalNumberOfDecimalPlaceholdersInFormat
        self.typeIdentifier = typeIdentifier
        self.useAccountingStyle = useAccountingStyle
        self.version = version
    }
}

// MARK: TableCustomFormatNumberFormatDataSchema convenience initializers and mutators

public extension TableCustomFormatNumberFormatDataSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCustomFormatNumberFormatDataSchema.self, from: data)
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
        currencyCode: String?? = nil,
        decimalWidth: Int?? = nil,
        formatContainsIntegerToken: Bool?? = nil,
        fractionAccuracy: TableCellFormatFractionFormatAccuracySchema?? = nil,
        indexFromRightOfLastDigitPlaceholder: Int?? = nil,
        interstitialStringInsertionIndexes: [Int]?? = nil,
        interstitialStrings: [String]?? = nil,
        isComplexFormat: Bool?? = nil,
        minimumIntegerWidth: Int?? = nil,
        numberOfHashDecimalPlaceholders: Int?? = nil,
        numberOfNonSpaceDecimalPlaceholderDigits: Int?? = nil,
        numberOfNonSpaceIntegerPlaceholderDigits: Int?? = nil,
        presetIdentifier: String?? = nil,
        requiresFractionReplacement: Bool?? = nil,
        scaleFactor: Double?? = nil,
        showThousandsSeparator: Bool?? = nil,
        totalNumberOfDecimalPlaceholdersInFormat: Int?? = nil,
        typeIdentifier: TableCustomFormatNumberFormatDataSchemaTypeIdentifier?? = nil,
        useAccountingStyle: Bool?? = nil,
        version: String?? = nil
    ) -> TableCustomFormatNumberFormatDataSchema {
        return TableCustomFormatNumberFormatDataSchema(
            currencyCode: currencyCode ?? self.currencyCode,
            decimalWidth: decimalWidth ?? self.decimalWidth,
            formatContainsIntegerToken: formatContainsIntegerToken ?? self.formatContainsIntegerToken,
            fractionAccuracy: fractionAccuracy ?? self.fractionAccuracy,
            indexFromRightOfLastDigitPlaceholder: indexFromRightOfLastDigitPlaceholder ?? self.indexFromRightOfLastDigitPlaceholder,
            interstitialStringInsertionIndexes: interstitialStringInsertionIndexes ?? self.interstitialStringInsertionIndexes,
            interstitialStrings: interstitialStrings ?? self.interstitialStrings,
            isComplexFormat: isComplexFormat ?? self.isComplexFormat,
            minimumIntegerWidth: minimumIntegerWidth ?? self.minimumIntegerWidth,
            numberOfHashDecimalPlaceholders: numberOfHashDecimalPlaceholders ?? self.numberOfHashDecimalPlaceholders,
            numberOfNonSpaceDecimalPlaceholderDigits: numberOfNonSpaceDecimalPlaceholderDigits ?? self.numberOfNonSpaceDecimalPlaceholderDigits,
            numberOfNonSpaceIntegerPlaceholderDigits: numberOfNonSpaceIntegerPlaceholderDigits ?? self.numberOfNonSpaceIntegerPlaceholderDigits,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            requiresFractionReplacement: requiresFractionReplacement ?? self.requiresFractionReplacement,
            scaleFactor: scaleFactor ?? self.scaleFactor,
            showThousandsSeparator: showThousandsSeparator ?? self.showThousandsSeparator,
            totalNumberOfDecimalPlaceholdersInFormat: totalNumberOfDecimalPlaceholdersInFormat ?? self.totalNumberOfDecimalPlaceholdersInFormat,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            useAccountingStyle: useAccountingStyle ?? self.useAccountingStyle,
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
