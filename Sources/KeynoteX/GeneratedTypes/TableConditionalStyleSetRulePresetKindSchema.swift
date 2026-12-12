import Foundation

/// The built-in conditional-highlighting preset this rule represents. A named preset
/// supplies the styling when `cell_style` and `text_style` are omitted; when either is
/// present, it overrides the preset. `custom`, or no value at all, makes the rule fully
/// custom.
///
/// The built-in conditional-highlighting preset that a rule represents.
///
/// It lets readers associate the rule with a known visual style.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ConditionalStyleSet.Rule.PresetKind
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
/// Blue cell fill with white text.
///
/// Blue text preset.
///
/// Bold text preset.
///
/// A fully custom style, set entirely by `cell_style` and `text_style`.
///
/// Gray text preset.
///
/// Green cell fill with white text.
///
/// Green text preset.
///
/// Italic text preset.
///
/// Orange cell fill with white text.
///
/// Red cell fill with white text.
///
/// Red text preset.
///
/// Teal cell fill with white text.
///
/// Yellow cell fill with white text.
public enum TableConditionalStyleSetRulePresetKindSchema: String, Codable, Hashable, Equatable, Sendable {
    case blueFill = "blue_fill"
    case blueText = "blue_text"
    case bold = "bold"
    case custom = "custom"
    case grayText = "gray_text"
    case greenFill = "green_fill"
    case greenText = "green_text"
    case italics = "italics"
    case orangeFill = "orange_fill"
    case redFill = "red_fill"
    case redText = "red_text"
    case tealFill = "teal_fill"
    case yellowFill = "yellow_fill"
}
