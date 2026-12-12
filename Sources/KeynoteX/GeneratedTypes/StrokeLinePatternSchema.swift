import Foundation

/// The pattern of the stroke: solid, dashed, or one of several brush styles.
///
/// The pattern that the reader uses to draw a stroke: solid, one of the dash styles, or one
/// of the brush styles.
///
/// `round_dash` also rounds the line's caps and joins, and a dashed line with round caps is
/// written as `round_dash` regardless of its dash pattern. Without round caps, a dash
/// pattern that doesn't match one of these cases is written as `short_dash`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stroke.Line.Pattern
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
/// A line that appears to be drawn with a calligraphy pen. Shown in Keynote as Calligraphy.
///
/// A line that appears to be drawn with a piece of chalk pulled along a chalkboard. Shown in
/// Keynote as Chalk.
///
/// A line that appears to be painted with a dry brush on paper. Shown in Keynote as “Dry
/// brush.”
///
/// A line that appears to be painted with a feathered brush on paper. Shown in Keynote as
/// “Feathered brush.”
///
/// A dashed line with long dashes. Shown in Keynote as “Long dash.”
///
/// A dashed line with medium dashes. Shown in Keynote as “Medium dash.”
///
/// A line that appears to be drawn with a pen that has uneven ink flow. Shown in Keynote as
/// Pen.
///
/// A dotted line, drawn with small round dashes. Shown in Keynote as “Rounded dash.”
///
/// A dashed line with short dashes. Shown in Keynote as “Short dash.”
///
/// A solid line. Shown in Keynote as Solid.
public enum StrokeLinePatternSchema: String, Codable, Hashable, Equatable, Sendable {
    case calligraphy = "calligraphy"
    case chalk = "chalk"
    case dryBrush = "dry_brush"
    case featheredBrush = "feathered_brush"
    case longDash = "long_dash"
    case mediumDash = "medium_dash"
    case pen = "pen"
    case roundDash = "round_dash"
    case shortDash = "short_dash"
    case solid = "solid"
}
