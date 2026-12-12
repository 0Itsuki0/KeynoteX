import Foundation

/// A numbered list label.
///
/// Its numbers can be tiered, as in 1.1 and 1.2.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListLabelType.ListNumberLabel
/// for full documentation.
// MARK: - ListLabelTypeListNumberLabelSchema
public struct ListLabelTypeListNumberLabelSchema: Codable, Hashable, Equatable, Sendable {
    /// The numbering format for this level, such as numeric, Roman, or alphabetic. The default
    /// is a decimal number.
    @Indirect public var numberFormat: NumberFormatTypeSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The label's size, as a multiple of the text size at the start of the paragraph. The
    /// default is 1.0.
    public var scale: Double?
    /// Whether the numbers are tiered. The default is `false`.
    public var tiered: Bool?
    public let typeIdentifier: ListLabelTypeListNumberLabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case numberFormat = "number_format"
        case presetIdentifier = "preset_identifier"
        case scale = "scale"
        case tiered = "tiered"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(numberFormat: NumberFormatTypeSchema?, presetIdentifier: String?, scale: Double?, tiered: Bool?, typeIdentifier: ListLabelTypeListNumberLabelSchemaTypeIdentifier?, version: String?) {
        self.numberFormat = numberFormat
        self.presetIdentifier = presetIdentifier
        self.scale = scale
        self.tiered = tiered
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ListLabelTypeListNumberLabelSchema convenience initializers and mutators

public extension ListLabelTypeListNumberLabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListLabelTypeListNumberLabelSchema.self, from: data)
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
        numberFormat: NumberFormatTypeSchema?? = nil,
        presetIdentifier: String?? = nil,
        scale: Double?? = nil,
        tiered: Bool?? = nil,
        typeIdentifier: ListLabelTypeListNumberLabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ListLabelTypeListNumberLabelSchema {
        return ListLabelTypeListNumberLabelSchema(
            numberFormat: numberFormat ?? self.numberFormat,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            scale: scale ?? self.scale,
            tiered: tiered ?? self.tiered,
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
