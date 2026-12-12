import Foundation

/// The time unit for the first value of relative date predicates (`date_is_in_the_last`,
/// `date_is_in_the_next`, `date_before_relative`, `date_after_relative`,
/// `date_between_relative`, `date_in_this`). For example, a `value1` of 5 with a
/// `date_qualifier1` of `years` means “5 years.” It's required for these predicates.
///
/// The time unit for the second value of relative-date range predicates
/// (`date_between_relative`). It's required only when both ends of the range need separate
/// units.
///
/// A time unit for relative date predicates, as in “in the last 5 years.”
///
/// It's used by predicates that take a unit count as their value, such as
/// `date_is_in_the_last`, `date_is_in_the_next`, `date_before_relative`,
/// `date_after_relative`, `date_between_relative`, and `date_in_this`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate.DateQualifier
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
/// The unit count is in the past, for use with the `date_before_relative` and
/// `date_after_relative` predicates.
///
/// Days
///
/// The unit count is in the future, for use with the `date_before_relative` and
/// `date_after_relative` predicates.
///
/// Months
///
/// Quarters
///
/// Weeks
///
/// Years
public enum TablePredicateDateQualifierSchema: String, Codable, Hashable, Equatable, Sendable {
    case ago = "ago"
    case days = "days"
    case fromNow = "from_now"
    case months = "months"
    case quarters = "quarters"
    case weeks = "weeks"
    case years = "years"
}
