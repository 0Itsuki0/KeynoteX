import Foundation

/// The position of a data point's value label relative to the point. Not every chart type
/// offers every position, and a position that isn't one of the values listed here isn't
/// preserved.
///
/// The position of a data point's value label, for a series that shows value labels.
///
/// Each chart type uses only the placements that suit it and replaces any other with one it
/// supports. A pie wedge or donut segment, for instance, keeps `inside` and `outside`, and
/// anything else (`auto` included) comes out as the automatic centered placement.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartSeries.SeriesValueLabelPosition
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
public enum ChartSeriesSeriesValueLabelPositionSchema: String, Codable, Hashable, Equatable, Sendable {
    case auto = "auto"
    case bottom = "bottom"
    case bottomLeft = "bottom_left"
    case bottomRight = "bottom_right"
    case center = "center"
    case inside = "inside"
    case insideBottom = "inside_bottom"
    case insideLeft = "inside_left"
    case insideRight = "inside_right"
    case insideTop = "inside_top"
    case outside = "outside"
    case outsideTop = "outside_top"
    case top = "top"
    case topLeft = "top_left"
    case topRight = "top_right"
    case valueLabelPositionLeft = "left"
    case valueLabelPositionRight = "right"
}
