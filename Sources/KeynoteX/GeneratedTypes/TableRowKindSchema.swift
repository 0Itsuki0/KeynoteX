import Foundation

/// The row's structural role: `body` for an ordinary data row. The other roles (group label,
/// subtotal, and grand total) are reserved for categorized and pivot tables, which version
/// 1.0 doesn't support.
///
/// The structural role of a row.
///
/// The default is `body`; the other cases are reserved for categorized and pivot tables,
/// which version 1.0 doesn't support.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Row.Kind for
/// full documentation.
public enum TableRowKindSchema: Codable, Hashable, Equatable, Sendable {
    case enumeration(TableKindSchema)
    case tableRowKindSchemaClass(TableRowKindSchemaClass)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(TableKindSchema.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(TableRowKindSchemaClass.self) {
            self = .tableRowKindSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(TableRowKindSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for TableRowKindSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .enumeration(let x):
            try container.encode(x)
        case .tableRowKindSchemaClass(let x):
            try container.encode(x)
        }
    }
}
