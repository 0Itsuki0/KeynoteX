import Foundation

/// The decoration shown at this end of the connection line, such as an arrowhead. The
/// default is `none`.
///
/// The head end of the shape, which is a line-end decoration, such as an arrowhead, at the
/// last point of the shape's `path`. Keynote only displays it for an open path. The default
/// is `none`.
///
/// The tail end of the shape, which is a line-end decoration, such as an arrowhead, at the
/// first point of the shape's `path`. Keynote only display it for an open path. The default
/// is `none`.
///
/// The head end of a line or connection line, drawn at its end point.
///
/// The tail end of a line or connection line, drawn at its start point.
///
/// A decoration drawn at the end of a connection line or of a shape's open path, such as an
/// arrowhead.
///
/// Decorations that can't be represented by one of these cases are written as
/// `simple_arrow`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/LineEnd for full
/// documentation.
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
/// A filled arrowhead, with a notched base. Shown in Keynote as “Filled arrow.”
///
/// A filled circle. Shown in Keynote as “Filled circle.”
///
/// A filled diamond. Shown in Keynote as “Filled diamond.”
///
/// A filled square. Shown in Keynote as “Filled square.”
///
/// A triangular arrowhead that points toward the center of the line instead of away from it.
/// Shown in Keynote as “Inverted arrow.”
///
/// A straight line across the end of the line, perpendicular to it. Shown in Keynote as
/// Line.
///
/// No decoration at this end of the line. Shown in Keynote as None.
///
/// An open arrowhead. Shown in Keynote as “Open arrow.”
///
/// An open circle. Shown in Keynote as “Open circle.”
///
/// An open square. Shown in Keynote as “Open square.”
///
/// A simple arrowhead. Shown in Keynote as “Simple arrow.”
public enum LineEndSchema: String, Codable, Hashable, Equatable, Sendable {
    case filledArrow = "filled_arrow"
    case filledCircle = "filled_circle"
    case filledDiamond = "filled_diamond"
    case filledSquare = "filled_square"
    case invertedArrow = "inverted_arrow"
    case line = "line"
    case none = "none"
    case openArrow = "open_arrow"
    case openCircle = "open_circle"
    case openSquare = "open_square"
    case simpleArrow = "simple_arrow"
}
