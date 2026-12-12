import Foundation

/// The numbering system used for the label, such as Western digits, Roman numerals, Latin
/// letters, or a Japanese, Chinese, Korean, Arabic, or Hebrew system. The default is
/// `numeric`.
///
/// A numbering system.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/NumberFormatType.Kind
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
/// Latin letters; use `upper` to choose between A and a.
///
/// Arabic-Indic digits.
///
/// Abjad numerals, in which Arabic letters carry numeric values.
///
/// Arabic letters in alphabetical order.
///
/// Hebrew letters in alphabetical order.
///
/// Traditional Hebrew numerals, in which letters carry numeric values.
///
/// Hiragana characters in aiueo order.
///
/// Hiragana characters in iroha order.
///
/// Japanese ideographic numerals; set `formal` for the formal form.
///
/// Katakana characters in aiueo order.
///
/// Katakana characters in iroha order.
///
/// Korean syllables in ga, na, da order.
///
/// Western digits: 1, 2, 3.
///
/// Roman numerals; use `upper` to choose between I and i.
///
/// Simplified Chinese ideographic numerals; set `formal` for the formal form.
///
/// Traditional Chinese ideographic numerals; set `formal` for the formal form.
public enum NumberFormatTypeKindSchema: String, Codable, Hashable, Equatable, Sendable {
    case alpha = "alpha"
    case arabian = "arabian"
    case arabianAbjad = "arabian_abjad"
    case arabianAlpha = "arabian_alpha"
    case hebrew = "hebrew"
    case hebrewBiblical = "hebrew_biblical"
    case hiragana = "hiragana"
    case hiraganaIroha = "hiragana_iroha"
    case japanese = "japanese"
    case katakana = "katakana"
    case katakanaIroha = "katakana_iroha"
    case korean = "korean"
    case numeric = "numeric"
    case roman = "roman"
    case simplifiedChinese = "simplified_chinese"
    case traditionalChinese = "traditional_chinese"
}
