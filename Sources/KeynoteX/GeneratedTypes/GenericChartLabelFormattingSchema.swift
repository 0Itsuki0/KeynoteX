import Foundation

/// An object with only the properties of ChartLabelFormatting.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `ChartLabelFormatting`, though, so this
/// object never appears in a document; its properties appear only as part of the types that
/// adopt `ChartLabelFormatting`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericChartLabelFormatting
/// for full documentation.
// MARK: - GenericChartLabelFormattingSchema
public struct GenericChartLabelFormattingSchema: Codable, Hashable, Equatable, Sendable {
    /// The currency code, accounting style, decimal places, negative-number style, and thousands
    /// separator of the label, used when `label_format_type` is `currency`. It takes the place
    /// of `label_number_format` for currency labels, and it's what preserves the currency code;
    /// a prefix or suffix and a custom format string aren't preserved.
    @Indirect public var labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?
    /// The date and time format of the label, used when `label_format_type` is `date_time`. An
    /// empty format string is treated as no format at all and isn't preserved.
    @Indirect public var labelDateFormat: TableCellFormatDateTimeFormatSchema?
    /// The label's duration format, used when `label_format_type` is `duration`. It covers
    /// automatic units, the smallest and largest unit, and the style.
    @Indirect public var labelDurationFormat: TableCellFormatDurationFormatSchema?
    /// The kind of formatting applied to the label's value. It also selects which of
    /// `label_number_format`, `label_currency_format`, `label_date_format`, and
    /// `label_duration_format` applies. `text`, `boolean`, and `base` have no equivalent for
    /// chart labels and behave like `number`, which is also what omitting this property means.
    public var labelFormatType: TableCellFormatFormatTypeSchema?
    /// The decimal places, negative-number style, and thousands separator of the label, used for
    /// number, percentage, and scientific labels. A value of 253 for decimal places means
    /// automatic. It's omitted for fraction, base, and custom labels, which have none of these
    /// attributes; a prefix or suffix, a fraction accuracy, and a custom format string aren't
    /// preserved. Currency labels use `label_currency_format` instead. On a stacked chart whose
    /// value axis has a `ChartValueAxis.scale` of `percent`, the value labels of each series
    /// don't use this format, and their decimal places, negative-number style, and thousands
    /// separator aren't preserved.
    @Indirect public var labelNumberFormat: TableCellFormatNumberFormatSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: GenericChartLabelFormattingSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case labelCurrencyFormat = "label_currency_format"
        case labelDateFormat = "label_date_format"
        case labelDurationFormat = "label_duration_format"
        case labelFormatType = "label_format_type"
        case labelNumberFormat = "label_number_format"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?, labelDateFormat: TableCellFormatDateTimeFormatSchema?, labelDurationFormat: TableCellFormatDurationFormatSchema?, labelFormatType: TableCellFormatFormatTypeSchema?, labelNumberFormat: TableCellFormatNumberFormatSchema?, presetIdentifier: String?, typeIdentifier: GenericChartLabelFormattingSchemaTypeIdentifier?, version: String?) {
        self.labelCurrencyFormat = labelCurrencyFormat
        self.labelDateFormat = labelDateFormat
        self.labelDurationFormat = labelDurationFormat
        self.labelFormatType = labelFormatType
        self.labelNumberFormat = labelNumberFormat
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GenericChartLabelFormattingSchema convenience initializers and mutators

public extension GenericChartLabelFormattingSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericChartLabelFormattingSchema.self, from: data)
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
        labelCurrencyFormat: TableCellFormatCurrencyFormatSchema?? = nil,
        labelDateFormat: TableCellFormatDateTimeFormatSchema?? = nil,
        labelDurationFormat: TableCellFormatDurationFormatSchema?? = nil,
        labelFormatType: TableCellFormatFormatTypeSchema?? = nil,
        labelNumberFormat: TableCellFormatNumberFormatSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: GenericChartLabelFormattingSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GenericChartLabelFormattingSchema {
        return GenericChartLabelFormattingSchema(
            labelCurrencyFormat: labelCurrencyFormat ?? self.labelCurrencyFormat,
            labelDateFormat: labelDateFormat ?? self.labelDateFormat,
            labelDurationFormat: labelDurationFormat ?? self.labelDurationFormat,
            labelFormatType: labelFormatType ?? self.labelFormatType,
            labelNumberFormat: labelNumberFormat ?? self.labelNumberFormat,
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
