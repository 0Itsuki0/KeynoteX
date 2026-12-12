import Foundation

/// The kind of line spacing, which sets how `value` is interpreted: `relative` treats it as
/// a multiple of the natural line height; `minimum`, `exact`, and `maximum` treat it as a
/// line height in points; and `between` treats it as extra space added between lines. The
/// default is `relative`.
///
/// A kind of line spacing.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/LineSpacingType.LineSpacingKindType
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
/// `value` points of space are added between lines, in addition to the natural line height.
///
/// Lines are exactly `value` points apart.
///
/// Lines are at most `value` points apart.
///
/// Lines are at least `value` points apart.
///
/// `value` is a multiple of the natural line height; 1.0 is single-spaced. Shown in Keynote
/// as Lines.
public enum LineSpacingTypeLineSpacingKindTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case between = "between"
    case exact = "exact"
    case maximum = "maximum"
    case minimum = "minimum"
    case relative = "relative"
}
