import Foundation

/// The decoration around the number: `decimal` for a trailing period, `paren` for a trailing
/// parenthesis, `double_paren` for enclosing parentheses, `circled` (`numeric` kind only),
/// or `standard` (`hebrew_biblical` kind only). The default is `decimal`.
///
/// The decoration around a number, such as a trailing period or parentheses.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/NumberFormatType.Format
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
/// The number enclosed in a circle. Valid only with the `numeric` kind.
///
/// The number followed by a period, as in `1.`.
///
/// The number enclosed in parentheses, as in `(1)`.
///
/// The number followed by a closing parenthesis, as in `1)`.
///
/// The standard form of the number for its kind, with no added decoration. Valid only with
/// the `hebrew_biblical` kind.
public enum NumberFormatTypeFormatSchema: String, Codable, Hashable, Equatable, Sendable {
    case circled = "circled"
    case decimal = "decimal"
    case doubleParen = "double_paren"
    case paren = "paren"
    case standard = "standard"
}
