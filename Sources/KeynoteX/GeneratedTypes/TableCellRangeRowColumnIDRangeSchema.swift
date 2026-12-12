import Foundation

/// The range that the cell's `formula` populates when it spills, with this cell at its top
/// left. It's only meaningful for a cell whose formula spills, and it's absent when the
/// spill is blocked. The other cells in the range hold the last spilled result and are
/// replaced on re-evaluation. A corner ID matching no row or column of this table is ignored
/// without a warning, and the cells it would have covered keep the values written for them.
///
/// A range addressed by the row and column IDs of its top-left and bottom-right cells.
///
/// Using IDs rather than indexes keeps the range stable across row and column insertions and
/// deletions. Resolve each ID against the `row_identifier`s of the rows in `content` and the
/// `column_identifier`s in `column_headers`; a range can name a row that `content` omits,
/// and such a range can't be located.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellRange.RowColumnIdRange
/// for full documentation.
// MARK: - TableCellRangeRowColumnIDRangeSchema
public struct TableCellRangeRowColumnIDRangeSchema: Codable, Hashable, Equatable, Sendable {
    /// The column ID of the bottom-right cell of the range.
    public var bottomRightColumnIdentifier: String
    /// The row ID of the bottom-right cell of the range.
    public var bottomRightRowIdentifier: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The column ID of the top-left cell of the range.
    public var topLeftColumnIdentifier: String
    /// The row ID of the top-left cell of the range.
    public var topLeftRowIdentifier: String
    public var typeIdentifier: TableCellRangeRowColumnIDRangeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bottomRightColumnIdentifier = "bottom_right_column_identifier"
        case bottomRightRowIdentifier = "bottom_right_row_identifier"
        case presetIdentifier = "preset_identifier"
        case topLeftColumnIdentifier = "top_left_column_identifier"
        case topLeftRowIdentifier = "top_left_row_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bottomRightColumnIdentifier: String, bottomRightRowIdentifier: String, presetIdentifier: String?, topLeftColumnIdentifier: String, topLeftRowIdentifier: String, typeIdentifier: TableCellRangeRowColumnIDRangeSchemaTypeIdentifier?, version: String?) {
        self.bottomRightColumnIdentifier = bottomRightColumnIdentifier
        self.bottomRightRowIdentifier = bottomRightRowIdentifier
        self.presetIdentifier = presetIdentifier
        self.topLeftColumnIdentifier = topLeftColumnIdentifier
        self.topLeftRowIdentifier = topLeftRowIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellRangeRowColumnIDRangeSchema convenience initializers and mutators

public extension TableCellRangeRowColumnIDRangeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellRangeRowColumnIDRangeSchema.self, from: data)
    }

    init(_ json: String, using encoding: String.Encoding = .utf8) throws {
        guard let data = json.data(using: encoding) else {
            throw NSError(domain: "JSONDecoding", code: 0, userInfo: nil)
        }
        try self.init(data: data)
    }

    init(fromURL url: URL) throws {
        try self.init(data: try Data(contentsOf: url))
    }

    func with(
        bottomRightColumnIdentifier: String? = nil,
        bottomRightRowIdentifier: String? = nil,
        presetIdentifier: String?? = nil,
        topLeftColumnIdentifier: String? = nil,
        topLeftRowIdentifier: String? = nil,
        typeIdentifier: TableCellRangeRowColumnIDRangeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellRangeRowColumnIDRangeSchema {
        return TableCellRangeRowColumnIDRangeSchema(
            bottomRightColumnIdentifier: bottomRightColumnIdentifier ?? self.bottomRightColumnIdentifier,
            bottomRightRowIdentifier: bottomRightRowIdentifier ?? self.bottomRightRowIdentifier,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            topLeftColumnIdentifier: topLeftColumnIdentifier ?? self.topLeftColumnIdentifier,
            topLeftRowIdentifier: topLeftRowIdentifier ?? self.topLeftRowIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
