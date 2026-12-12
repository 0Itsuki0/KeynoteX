import Foundation

/// The display unit for the first value of duration predicates. The duration value itself is
/// stored as a number of seconds, and this unit determines how to interpret it; for example,
/// 3600 seconds with a `duration_unit1` of `hour` means “1 hour.” It's required for duration
/// predicates.
///
/// The display unit for the second value of duration range predicates
/// (`duration_is_between`, `duration_is_not_between`). It's required when those predicates
/// are used.
///
/// The display unit for a duration predicate's values.
///
/// The duration value itself is stored as a number of seconds; this unit indicates how to
/// interpret and render that value. For example, a value of 7200 with the unit `hour` means
/// “2 hours.” It's required for a predicate with duration values to be read back correctly.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate.DurationUnit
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
/// Days
///
/// Hours
///
/// Milliseconds
///
/// Minutes
///
/// Seconds
///
/// Weeks
public enum TablePredicateDurationUnitSchema: String, Codable, Hashable, Equatable, Sendable {
    case day = "day"
    case hour = "hour"
    case millisecond = "millisecond"
    case minute = "minute"
    case second = "second"
    case week = "week"
}
