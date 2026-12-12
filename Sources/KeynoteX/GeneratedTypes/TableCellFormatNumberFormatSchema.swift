import Foundation

/// The decimal places, negative-number style, and thousands separator of the label, used for
/// number, percentage, and scientific labels. A value of 253 for decimal places means
/// automatic. It's omitted for fraction, base, and custom labels, which have none of these
/// attributes; a prefix or suffix, a fraction accuracy, and a custom format string aren't
/// preserved. Currency labels use `label_currency_format` instead. On a stacked chart whose
/// value axis has a `ChartValueAxis.scale` of `percent`, the value labels of each series
/// don't use this format, and their decimal places, negative-number style, and thousands
/// separator aren't preserved.
///
/// Options for plain numeric, percentage, and scientific formatting.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.NumberFormat
/// for full documentation.
///
/// The options for the `number`, `percentage`, and `scientific` format types.
// MARK: - TableCellFormatNumberFormatSchema
public struct TableCellFormatNumberFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The number of decimal places to display, `0` through 30; a negative value is treated as
    /// zero rather than rejected. The value 253 means automatic (as many decimal places as the
    /// value needs) rather than a digit count.
    public var decimalPlaces: Int?
    /// The display style for negative numbers.
    public var negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCellFormatNumberFormatSchemaTypeIdentifier?
    /// Whether to insert a thousands separator (for example, 1,234,567).
    public var useThousandsSeparator: Bool?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case decimalPlaces = "decimal_places"
        case negativeNumberStyle = "negative_number_style"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case useThousandsSeparator = "use_thousands_separator"
        case version = "version"
    }

    public init(decimalPlaces: Int?, negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?, presetIdentifier: String?, typeIdentifier: TableCellFormatNumberFormatSchemaTypeIdentifier?, useThousandsSeparator: Bool?, version: String?) {
        self.decimalPlaces = decimalPlaces
        self.negativeNumberStyle = negativeNumberStyle
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.useThousandsSeparator = useThousandsSeparator
        self.version = version
    }
}

// MARK: TableCellFormatNumberFormatSchema convenience initializers and mutators

public extension TableCellFormatNumberFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatNumberFormatSchema.self, from: data)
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
        decimalPlaces: Int?? = nil,
        negativeNumberStyle: TableCellFormatNegativeNumberStyleSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormatNumberFormatSchemaTypeIdentifier?? = nil,
        useThousandsSeparator: Bool?? = nil,
        version: String?? = nil
    ) -> TableCellFormatNumberFormatSchema {
        return TableCellFormatNumberFormatSchema(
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
