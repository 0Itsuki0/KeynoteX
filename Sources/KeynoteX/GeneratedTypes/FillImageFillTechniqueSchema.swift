import Foundation

/// How the image fill covers the filled area.
///
/// The technique the reader uses to fit the image to the fill area.
///
/// The technique also determines whether the image keeps its aspect ratio: one technique
/// distorts the image to the area, two preserve the ratio (cropping the overhang or leaving
/// the area showing through), and two show the image at a size of its own.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Fill.ImageFill.Technique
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
/// Draws the image once at its own size, scaled by `Fill.ImageFill.scale_percent`, centered
/// in the area and clipped by it, so a larger image is cropped on all four sides and a
/// smaller one leaves the area showing around it.
///
/// Draws the image so that it keeps its aspect ratio and completely covers the filled area,
/// cropping what overhangs on the longer axis.
///
/// Draws the image so that it keeps its aspect ratio and fits completely within the filled
/// area, which shows through on the two sides where the image falls short.
///
/// Draws the image stretched over the filled area, scaling its width and height
/// independently and distorting it unless the area already shares the image's proportions.
///
/// Repeats the image at its own size, scaled by `Fill.ImageFill.scale_percent`, to cover the
/// area. The first tile is placed at the filled area's top-left corner.
public enum FillImageFillTechniqueSchema: String, Codable, Hashable, Equatable, Sendable {
    case naturalSize = "natural_size"
    case scaleToFill = "scale_to_fill"
    case scaleToFit = "scale_to_fit"
    case stretch = "stretch"
    case tile = "tile"
}
