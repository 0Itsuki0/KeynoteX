import Foundation

/// The kind of comparison or test to perform. It determines which of `value1`, `value2`,
/// `value_list`, `qualifier`, `date_qualifier1`, `date_qualifier2`, `duration_unit1`, and
/// `duration_unit2` are required.
///
/// The type of conditional test to perform.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate.PredicateType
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
/// Cell date is after a relative offset of `value1` time units (the unit is given by
/// `date_qualifier1`).
///
/// Cell date is before a relative offset of `value1` time units (the unit is given by
/// `date_qualifier1`).
///
/// Cell date is between two relative offsets of `value1` and `value2` time units.
///
/// Cell date is in the day, week, month, or year (the unit is given by `date_qualifier1`).
///
/// Cell date is after `value1`.
///
/// Cell date is before `value1`.
///
/// Cell date is between `value1` and `value2`.
///
/// Cell date is exactly `value1`.
///
/// Cell date is within the last `value1` units (the unit is given by `date_qualifier1`).
///
/// Cell date is within the next `value1` units (the unit is given by `date_qualifier1`).
///
/// Cell date is on the same calendar day as `value1`. It's distinct from `date_is_exactly`.
///
/// Cell date is today.
///
/// Cell date is tomorrow.
///
/// Cell date is yesterday.
///
/// Cell is one of the distinct values in the column.
///
/// Cell value is duplicated elsewhere in the column.
///
/// Cell duration is above the average.
///
/// Cell duration is below the average.
///
/// Cell duration is in the bottom N values (or bottom N percent) of its column. The
/// threshold N is given by `value1`.
///
/// Cell duration is between `value1` and `value2`.
///
/// Cell duration equals `value1`.
///
/// Cell duration is greater than `value1`.
///
/// Cell duration is greater than or equal to `value1`.
///
/// Cell duration is less than `value1`.
///
/// Cell duration is less than or equal to `value1`.
///
/// Cell duration isn't between `value1` and `value2`.
///
/// Cell duration doesn't equal `value1`.
///
/// Cell duration is in the top N values (or top N percent) of its column. The threshold N is
/// given by `value1`.
///
/// Cell matches an arbitrary formula-based predicate. The formula text is given by `value1`,
/// in the consuming application's formula syntax.
///
/// Cell value matches any value in `value_list`.
///
/// Cell is blank.
///
/// Cell checkbox is checked.
///
/// Cell value is FALSE.
///
/// Cell numeric value is negative (< 0).
///
/// Cell isn't blank.
///
/// Cell checkbox isn't checked.
///
/// Cell numeric value is zero or positive (>= 0).
///
/// Cell value is TRUE.
///
/// Cell value matches none of the values in `value_list`.
///
/// The column is filtered by a pivot table's source predicates. It's reserved for pivot
/// tables, which version 1.0 doesn't support.
///
/// The row is filtered by a pivot table's source predicates. It's reserved for pivot tables,
/// which version 1.0 doesn't support.
///
/// Cell text begins with `value1`.
///
/// Cell text contains `value1`.
///
/// Cell text doesn't contain `value1`.
///
/// Cell text ends with `value1`.
///
/// Cell text is exactly `value1`.
///
/// Cell text isn't `value1`.
///
/// Cell text doesn't end with `value1`.
///
/// Cell text doesn't begin with `value1`.
///
/// Cell value is unique in the column.
///
/// Cell value is above the column or row average.
///
/// Cell value is below the column or row average.
///
/// Cell value is between `value1` and `value2` (inclusive).
///
/// Cell value is in the bottom N values (or bottom N percent) of its column. The threshold N
/// is given by `value1`.
///
/// Cell value equals `value1`.
///
/// Cell value is greater than `value1`.
///
/// Cell value is greater than or equal to `value1`.
///
/// Cell value is less than `value1`.
///
/// Cell value is less than or equal to `value1`.
///
/// Cell value isn't between `value1` and `value2`.
///
/// Cell value doesn't equal `value1`.
///
/// Cell value is in the top N values (or top N percent) of its column. The threshold N is
/// given by `value1`.
public enum TablePredicatePredicateTypeSchema: String, Codable, Hashable, Equatable, Sendable {
    case dateAfterRelative = "date_after_relative"
    case dateBeforeRelative = "date_before_relative"
    case dateBetweenRelative = "date_between_relative"
    case dateInThis = "date_in_this"
    case dateIsAfter = "date_is_after"
    case dateIsBefore = "date_is_before"
    case dateIsBetween = "date_is_between"
    case dateIsExactly = "date_is_exactly"
    case dateIsInTheLast = "date_is_in_the_last"
    case dateIsInTheNext = "date_is_in_the_next"
    case dateIsTheDate = "date_is_the_date"
    case dateIsToday = "date_is_today"
    case dateIsTomorrow = "date_is_tomorrow"
    case dateIsYesterday = "date_is_yesterday"
    case distincts = "distincts"
    case duplicates = "duplicates"
    case durationAboveAverage = "duration_above_average"
    case durationBelowAverage = "duration_below_average"
    case durationBottom = "duration_bottom"
    case durationIsBetween = "duration_is_between"
    case durationIsEqual = "duration_is_equal"
    case durationIsGreaterThan = "duration_is_greater_than"
    case durationIsGreaterThanOrEqual = "duration_is_greater_than_or_equal"
    case durationIsLessThan = "duration_is_less_than"
    case durationIsLessThanOrEqual = "duration_is_less_than_or_equal"
    case durationIsNotBetween = "duration_is_not_between"
    case durationIsNotEqual = "duration_is_not_equal"
    case durationTop = "duration_top"
    case formula = "formula"
    case inList = "in_list"
    case isBlank = "is_blank"
    case isChecked = "is_checked"
    case isFalse = "is_false"
    case isNegative = "is_negative"
    case isNotBlank = "is_not_blank"
    case isNotChecked = "is_not_checked"
    case isPositive = "is_positive"
    case isTrue = "is_true"
    case notInList = "not_in_list"
    case pivotSourceFilteredForColumn = "pivot_source_filtered_for_column"
    case pivotSourceFilteredForRow = "pivot_source_filtered_for_row"
    case textBeginsWith = "text_begins_with"
    case textContains = "text_contains"
    case textDoesNotContain = "text_does_not_contain"
    case textEndsWith = "text_ends_with"
    case textIs = "text_is"
    case textIsNot = "text_is_not"
    case textNotEndsWith = "text_not_ends_with"
    case textNotStartsWith = "text_not_starts_with"
    case uniques = "uniques"
    case valueAboveAverage = "value_above_average"
    case valueBelowAverage = "value_below_average"
    case valueBetween = "value_between"
    case valueBottom = "value_bottom"
    case valueEqual = "value_equal"
    case valueGreaterThan = "value_greater_than"
    case valueGreaterThanOrEqual = "value_greater_than_or_equal"
    case valueLessThan = "value_less_than"
    case valueLessThanOrEqual = "value_less_than_or_equal"
    case valueNotBetween = "value_not_between"
    case valueNotEqual = "value_not_equal"
    case valueTop = "value_top"
}
