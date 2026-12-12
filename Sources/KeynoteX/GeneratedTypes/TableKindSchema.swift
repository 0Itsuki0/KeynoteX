import Foundation

/// An ordinary data column.
///
/// A pivot table's grand-total column, which version 1.0 doesn't support.
///
/// A pivot table's subtotal column for one group, which version 1.0 doesn't support.
///
/// An ordinary data row.
///
/// A grand-total row in a categorized or pivot table, which version 1.0 doesn't support.
///
/// A subtotal row for one group in a categorized or pivot table, which version 1.0 doesn't
/// support.
public enum TableKindSchema: String, Codable, Hashable, Equatable, Sendable {
    case body = "body"
    case grandTotal = "grand_total"
    case groupSubtotal = "group_subtotal"
}
