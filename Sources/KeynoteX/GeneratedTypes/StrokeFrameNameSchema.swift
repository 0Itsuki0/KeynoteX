import Foundation

/// The name of the picture frame.
///
/// The name of the picture frame that Keynote uses to draw the border.
///
/// This frame is one of the artworks that Keynote ships. Only the frame listed here can be
/// written, so when an object has any other frame, Keynote writes it with no border. If a
/// frame of the given name can't be found, the stroke is skipped rather than being replaced
/// with a line, leaving the object unframed.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Stroke.Frame.Name for
/// full documentation.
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
/// The picture frame shown in Keynote as “Photo portfolio.”
///
/// The picture frame shown in Keynote as Renaissance.
///
/// The picture frame shown in Keynote as Scrapbook 2.
public enum StrokeFrameNameSchema: String, Codable, Hashable, Equatable, Sendable {
    case antique = "antique"
    case crayonLine = "crayon_line"
    case formalInset = "formal_inset"
    case formalShadow = "formal_shadow"
    case graphPaper = "graph_paper"
    case headlines = "headlines"
    case jetSet = "jet_set"
    case photoPortfolio1 = "photo_portfolio1"
    case portfolioInset = "portfolio_inset"
    case pushpin = "pushpin"
    case renaissance1 = "renaissance1"
    case scrapbook2B = "scrapbook2b"
    case storyboard = "storyboard"
    case vintageInset = "vintage_inset"
}
