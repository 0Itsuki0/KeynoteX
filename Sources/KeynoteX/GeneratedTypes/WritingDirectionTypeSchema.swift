import Foundation

/// The writing direction of the text: left to right, right to left, or natural for the
/// content.
///
/// The default writing direction for the table (left-to-right, right-to-left, or natural).
///
/// The writing direction: left to right, right to left, or natural for the content.
///
/// The writing direction of the paragraph, used only when the paragraph style leaves the
/// direction natural. A direction on the paragraph style takes precedence, and the
/// document's direction applies when neither sets one.
///
/// The writing direction of the text.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/WritingDirectionType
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
/// Lay the text out left to right.
///
/// Take the writing direction from the surrounding context: the paragraph style first, then
/// the document. A paragraph that defers in this way carries no direction of its own.
///
/// Lay the text out right to left.
public enum WritingDirectionTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case leftToRight = "left_to_right"
    case natural = "natural"
    case rightToLeft = "right_to_left"
}
