import Foundation

/// Whether this row is visible, and if not, whether the user hid it or the active filter
/// excluded it. Rows that aren't visible remain in `content`.
///
/// Whether a row is visible, and if not, whether it was hidden explicitly or excluded by the
/// active filter.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Row.VisibilityState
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
/// The row didn't pass the active filter rules in `transformation.filter_set`. Disabling the
/// filter or removing the failing rule makes the row visible again.
///
/// The user hid the row with the Hide Row command.
///
/// The row is shown.
public enum TableRowVisibilityStateSchema: String, Codable, Hashable, Equatable, Sendable {
    case filtered = "filtered"
    case userHidden = "user_hidden"
    case visible = "visible"
}
