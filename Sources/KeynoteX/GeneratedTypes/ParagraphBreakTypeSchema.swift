import Foundation

/// The break that ends the paragraph. By default, paragraphs are separated by a normal
/// paragraph break.
///
/// The break that ends a paragraph.
///
/// It decides where the following text resumes: the next line, the next column, or the next
/// page.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Paragraph.BreakType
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
/// Column break.
///
/// No terminating break; only the last paragraph of the text can lack one, and there `none`
/// is equivalent to omitting `break_type`. On any earlier paragraph a normal paragraph break
/// is inserted instead.
///
/// A paragraph break that prevents topic or list labeling.
///
/// Page break.
///
/// Paragraph break.
///
/// Section break. Keynote has no sections: `section` is always replaced by a page break,
/// which in Keynote only ends the paragraph. Use `para` instead.
public enum ParagraphBreakTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case column = "column"
    case none = "none"
    case nontopic = "nontopic"
    case page = "page"
    case para = "para"
    case section = "section"
}
