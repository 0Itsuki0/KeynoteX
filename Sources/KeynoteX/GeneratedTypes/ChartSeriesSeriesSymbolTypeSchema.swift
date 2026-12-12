import Foundation

/// The shape of the data symbol drawn at each data point, or `none` for no data symbol. Data
/// symbols exist only on 2D line, area, scatter, radar, and mixed line or area series, not
/// on bubble or 3D series. Setting any shape other than `none` also turns data symbols on.
///
/// The shape of the data symbol drawn at each of a series' data points.
///
/// It also sets whether data symbols are drawn at all: `none` turns them off, and any other
/// case turns them on. Only a series that draws an editable data symbol uses it; a bubble
/// series doesn't, because its circles are sized from the data.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartSeries.SeriesSymbolType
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
/// A triangle pointing the opposite way from `triangle`, apex toward the bottom.
public enum ChartSeriesSeriesSymbolTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case circle = "circle"
    case diamond = "diamond"
    case none = "none"
    case plus = "plus"
    case square = "square"
    case triangle = "triangle"
    case x = "x"
    case yield = "yield"
}
