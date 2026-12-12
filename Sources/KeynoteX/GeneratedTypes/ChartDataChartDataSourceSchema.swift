import Foundation

/// The source of the chart's data. Only `chart_data_grid` is supported: that is the value
/// always written, and any other value is ignored, so the grid in `rows` is used either
/// way.
///
/// The stated source of a chart's values.
///
/// It's recorded for provenance only: the grid in `rows` is what is read, whatever this
/// value is.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartData.ChartDataSource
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
/// The chart's data is the grid carried in `rows`. This is the only supported source, and
/// the only value ever written.
///
/// Reserved for data drawn from table formula references and expressions. Not supported, and
/// never written.
///
/// A value for a chart whose data source hasn't been set. It's never written and, like every
/// other value of this property, has no effect: the grid in `rows` is used either way.
public enum ChartDataChartDataSourceSchema: String, Codable, Hashable, Equatable, Sendable {
    case chartDataGrid = "chart_data_grid"
    case tableFormulaReferences = "table_formula_references"
    case uninitialized = "uninitialized"
}
