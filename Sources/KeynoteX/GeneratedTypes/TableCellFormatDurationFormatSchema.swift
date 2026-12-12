import Foundation

/// The label's duration format, used when `label_format_type` is `duration`. It covers
/// automatic units, the smallest and largest unit, and the style.
///
/// Options for duration formatting.
///
/// They set how a span of time is broken into units and displayed.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.DurationFormat
/// for full documentation.
///
/// The options for the `duration` format type (its unit range and style).
// MARK: - TableCellFormatDurationFormatSchema
public struct TableCellFormatDurationFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The largest unit to include in the displayed duration. It's used only when
    /// `use_automatic_units` is `false`.
    public var largestUnit: TableCellFormatDurationFormatUnitSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The smallest unit to include in the displayed duration. It's used only when
    /// `use_automatic_units` is `false`.
    public var smallestUnit: TableCellFormatDurationFormatUnitSchema?
    /// The formatting style, which can be compact (“1h”), short (“1 hr”), or long (“1 hour”).
    public var style: TableCellFormatDurationFormatStyleSchema?
    public let typeIdentifier: TableCellFormatDurationFormatSchemaTypeIdentifier?
    /// Whether units are chosen automatically based on the duration's magnitude. If it's
    /// `false`, `smallest_unit` and `largest_unit` are used.
    public var useAutomaticUnits: Bool?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case largestUnit = "largest_unit"
        case presetIdentifier = "preset_identifier"
        case smallestUnit = "smallest_unit"
        case style = "style"
        case typeIdentifier = "type_identifier"
        case useAutomaticUnits = "use_automatic_units"
        case version = "version"
    }

    public init(largestUnit: TableCellFormatDurationFormatUnitSchema?, presetIdentifier: String?, smallestUnit: TableCellFormatDurationFormatUnitSchema?, style: TableCellFormatDurationFormatStyleSchema?, typeIdentifier: TableCellFormatDurationFormatSchemaTypeIdentifier?, useAutomaticUnits: Bool?, version: String?) {
        self.largestUnit = largestUnit
        self.presetIdentifier = presetIdentifier
        self.smallestUnit = smallestUnit
        self.style = style
        self.typeIdentifier = typeIdentifier
        self.useAutomaticUnits = useAutomaticUnits
        self.version = version
    }
}

// MARK: TableCellFormatDurationFormatSchema convenience initializers and mutators

public extension TableCellFormatDurationFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatDurationFormatSchema.self, from: data)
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
        largestUnit: TableCellFormatDurationFormatUnitSchema?? = nil,
        presetIdentifier: String?? = nil,
        smallestUnit: TableCellFormatDurationFormatUnitSchema?? = nil,
        style: TableCellFormatDurationFormatStyleSchema?? = nil,
        typeIdentifier: TableCellFormatDurationFormatSchemaTypeIdentifier?? = nil,
        useAutomaticUnits: Bool?? = nil,
        version: String?? = nil
    ) -> TableCellFormatDurationFormatSchema {
        return TableCellFormatDurationFormatSchema(
            largestUnit: largestUnit ?? self.largestUnit,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            smallestUnit: smallestUnit ?? self.smallestUnit,
            style: style ?? self.style,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            useAutomaticUnits: useAutomaticUnits ?? self.useAutomaticUnits,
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
