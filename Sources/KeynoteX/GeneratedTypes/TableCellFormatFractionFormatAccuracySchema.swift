import Foundation

/// The precision to use for the fraction representation.
///
/// The fraction display granularity. It's set only when the `format_string` includes a
/// fraction token such as `# ?/?`.
///
/// The granularity of a fraction display.
///
/// It's either a maximum digit count for the numerator and denominator, or a fixed
/// denominator such as halves or quarters.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.FractionFormat.Accuracy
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
/// A value that marks a range of cells with mixed fraction accuracies. It's not a value to
/// set on a single cell.
///
/// Fixed denominator of 8.
///
/// Fixed denominator of 2 (for example, 0/2, 1/2).
///
/// Fixed denominator of 100.
///
/// Fixed denominator of 4 (for example, 1/4, 3/4).
///
/// Fixed denominator of 16.
///
/// Fixed denominator of 10.
///
/// At most one digit in the numerator and denominator (for example, 1/2, 3/4).
///
/// At most three digits in the numerator and denominator.
///
/// At most two digits in the numerator and denominator (for example, 5/16, 22/87).
public enum TableCellFormatFractionFormatAccuracySchema: String, Codable, Hashable, Equatable, Sendable {
    case conflicting = "conflicting"
    case eighths = "eighths"
    case halves = "halves"
    case hundredths = "hundredths"
    case quarters = "quarters"
    case sixteenths = "sixteenths"
    case tenths = "tenths"
    case upToOneDigit = "up_to_one_digit"
    case upToThreeDigits = "up_to_three_digits"
    case upToTwoDigits = "up_to_two_digits"
}
