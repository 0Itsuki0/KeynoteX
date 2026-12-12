import Foundation

/// The column's structural role: `body` for an ordinary data column. The other roles (group
/// label, subtotal, and grand total) are reserved for pivot tables, which version 1.0
/// doesn't support.
///
/// The structural role of a column.
///
/// The default is `body`; the other cases are reserved for pivot tables, which version 1.0
/// doesn't support.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ColumnHeader.Kind
/// for full documentation.
public enum TableColumnHeaderKindSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(TableKindSchema)
    case tableColumnHeaderKindSchemaClass(TableColumnHeaderKindSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(TableKindSchema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(TableColumnHeaderKindSchemaClass.self) {
            self = .tableColumnHeaderKindSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(TableColumnHeaderKindSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for TableColumnHeaderKindSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .tableColumnHeaderKindSchemaClass(let x):
            try container.encode(x)
        }
    }
}
