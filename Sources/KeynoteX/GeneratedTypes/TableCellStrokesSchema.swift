import Foundation

/// The cell's stroke overrides for each edge (top, bottom, left, and right). An omitted edge
/// falls back to the table-level stroke for the cell's region.
///
/// The stroke overrides for the edges of a cell.
///
/// An omitted edge falls back to the table-level stroke for the cell's region (body, header,
/// or footer).
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Cell.Strokes for
/// full documentation.
// MARK: - TableCellStrokesSchema
public struct TableCellStrokesSchema: Codable, Hashable, Equatable, Sendable {
    /// The stroke along the bottom edge of the cell.
    public var bottom: StrokeSchema?
    /// The stroke along the left edge of the cell.
    public var strokesLeft: StrokeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The stroke along the right edge of the cell.
    public var strokesRight: StrokeSchema?
    /// The stroke along the top edge of the cell.
    public var top: StrokeSchema?
    public var typeIdentifier: TableCellStrokesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bottom = "bottom"
        case strokesLeft = "left"
        case presetIdentifier = "preset_identifier"
        case strokesRight = "right"
        case top = "top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bottom: StrokeSchema?, strokesLeft: StrokeSchema?, presetIdentifier: String?, strokesRight: StrokeSchema?, top: StrokeSchema?, typeIdentifier: TableCellStrokesSchemaTypeIdentifier?, version: String?) {
        self.bottom = bottom
        self.strokesLeft = strokesLeft
        self.presetIdentifier = presetIdentifier
        self.strokesRight = strokesRight
        self.top = top
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellStrokesSchema convenience initializers and mutators

public extension TableCellStrokesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellStrokesSchema.self, from: data)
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
        bottom: StrokeSchema?? = nil,
        strokesLeft: StrokeSchema?? = nil,
        presetIdentifier: String?? = nil,
        strokesRight: StrokeSchema?? = nil,
        top: StrokeSchema?? = nil,
        typeIdentifier: TableCellStrokesSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellStrokesSchema {
        return TableCellStrokesSchema(
            bottom: bottom ?? self.bottom,
            strokesLeft: strokesLeft ?? self.strokesLeft,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            strokesRight: strokesRight ?? self.strokesRight,
            top: top ?? self.top,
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
