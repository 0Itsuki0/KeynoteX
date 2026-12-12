import Foundation

/// The kind of formatting applied to the label's value. It also selects which of
/// `label_number_format`, `label_currency_format`, `label_date_format`, and
/// `label_duration_format` applies. `text`, `boolean`, and `base` have no equivalent for
/// chart labels and behave like `number`, which is also what omitting this property means.
///
/// The kind of formatting to apply (such as number, currency, or date). It determines which
/// sub-format property is read. Keynote doesn't write `automatic`: a cell set to Automatic
/// is written with the format its value is displayed in, such as `number` or `date_time`,
/// and opens set to that format rather than to Automatic, unless that format is `text`.
///
/// The kind of formatting to apply to a cell's value.
///
/// Each case selects which sub-format property of the cell format is read.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.FormatType
/// for full documentation.
///
/// The original font name, carried over from a PowerPoint presentation whose font was
/// substituted, so that the name can be restored if the presentation is exported back to
/// PowerPoint. It's absent when no substitution took place.
///
/// The dot added to the sides of characters for emphasis in Japanese text (boten).
///
/// The PostScript name of the font. Only the name is carried, not the font itself, so on a
/// device that doesn't have the font and can't download it, the text appears in a substitute
/// font.
///
/// The language ID of the text, for example, `en`, `en-GB`, or `sr-Cyrl`.
///
/// The character that text lines up on at a decimal tab stop, such as `.` or `,`. The
/// default is the decimal separator of the document's language.
///
/// The identifier or name of the paragraph style applied to the next paragraph created after
/// this one, such as a body style following a heading. It's matched first against the
/// identifiers of the styles in the document's stylesheet (a stylesheet entry's
/// `preset_identifier`), and then against style names. A value matching neither is ignored.
///
/// The identifier or name of the list style that text using this paragraph style starts
/// with, matched against list-style identifiers first, then names. A stylesheet list style's
/// identifier is normally its `preset_identifier`. `null` means no list style, and a value
/// matching no identifier and no name is ignored.
///
/// The PostScript name of the font used for list labels and numbers. Only the name is
/// carried, not the font itself, so on a device that doesn't have the font and can't
/// download it, the labels and numbers are drawn in a substitute font.
///
/// Inferred from the value's data type: numbers display as numbers, dates as dates, and so
/// on.
///
/// Display in a chosen numeric base (for example, binary, octal, hexadecimal). Shown in
/// Keynote as Numeral System.
///
/// Display as TRUE or FALSE (or as user-specified strings set in the Boolean format
/// options).
///
/// Currency formatting with a currency symbol or code and optional accounting style.
///
/// User-defined format string with optional conditional rules (see the table's custom
/// formats).
///
/// A date, a time, or both, formatted with a date and time format string.
///
/// Duration in chosen units (weeks, days, hours, and so on).
///
/// Display as a fraction at a chosen accuracy (such as halves, eighths, or up to a number of
/// digits).
///
/// Plain numeric formatting (decimal places, thousands separator, negative number style).
///
/// Numeric formatting where the displayed value is the underlying value multiplied by 100,
/// suffixed with “%.”
///
/// Scientific notation (for example, 1.23E+04).
///
/// Treat the value as raw text (no numeric or date interpretation). A reader in version 1.0
/// doesn't apply this format, so a cell written with it opens with the `automatic` format
/// instead.
public enum TableCellFormatFormatTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case automatic = "automatic"
    case base = "base"
    case boolean = "boolean"
    case currency = "currency"
    case custom = "custom"
    case dateTime = "date_time"
    case duration = "duration"
    case fraction = "fraction"
    case number = "number"
    case percentage = "percentage"
    case scientific = "scientific"
    case text = "text"
}
