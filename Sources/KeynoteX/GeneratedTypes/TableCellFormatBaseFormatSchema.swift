import Foundation

/// The options for the `base` format type (numeric base 2 through 36; for example, binary,
/// octal, or hexadecimal).
///
/// Options for formatting a number in a numeral system such as binary, octal, or
/// hexadecimal.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CellFormat.BaseFormat
/// for full documentation.
// MARK: - TableCellFormatBaseFormatSchema
public struct TableCellFormatBaseFormatSchema: Codable, Hashable, Equatable, Sendable {
    /// The numeric base, 1-36 (for example, 2 for binary, 8 for octal, or 16 for hexadecimal). A
    /// value outside that range is adjusted to the nearest supported base rather than rejected.
    public var base: Int?
    /// The minimum number of digits to display, padding with leading zeros if needed. Values are
    /// supported from `0` to 32; anything outside that range is adjusted to the nearest
    /// supported value rather than rejected.
    public var basePlaces: Int?
    /// Whether negative values are shown with a leading minus sign. If `false`, they are shown
    /// using two's complement in the chosen base.
    public var baseUseMinusSign: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCellFormatBaseFormatSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case base = "base"
        case basePlaces = "base_places"
        case baseUseMinusSign = "base_use_minus_sign"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(base: Int?, basePlaces: Int?, baseUseMinusSign: Bool?, presetIdentifier: String?, typeIdentifier: TableCellFormatBaseFormatSchemaTypeIdentifier?, version: String?) {
        self.base = base
        self.basePlaces = basePlaces
        self.baseUseMinusSign = baseUseMinusSign
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCellFormatBaseFormatSchema convenience initializers and mutators

public extension TableCellFormatBaseFormatSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCellFormatBaseFormatSchema.self, from: data)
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
        base: Int?? = nil,
        basePlaces: Int?? = nil,
        baseUseMinusSign: Bool?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCellFormatBaseFormatSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCellFormatBaseFormatSchema {
        return TableCellFormatBaseFormatSchema(
            base: base ?? self.base,
            basePlaces: basePlaces ?? self.basePlaces,
            baseUseMinusSign: baseUseMinusSign ?? self.baseUseMinusSign,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
