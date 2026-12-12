import Foundation

/// A text list label, such as a bullet character or a short string.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ListLabelType.ListStringLabel
/// for full documentation.
// MARK: - ListLabelTypeListStringLabelSchema
public struct ListLabelTypeListStringLabelSchema: Codable, Hashable, Equatable, Sendable {
    /// The vertical shift of the label from its default position, in points; a positive value
    /// raises it. The default is 0.0.
    public var offset: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The label's size, as a multiple of the text size at the start of the paragraph. The
    /// default is 1.0.
    public var scale: Double?
    /// The string shown as the label.
    public var string: String
    public let typeIdentifier: ListLabelTypeListStringLabelSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case offset = "offset"
        case presetIdentifier = "preset_identifier"
        case scale = "scale"
        case string = "string"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(offset: Double?, presetIdentifier: String?, scale: Double?, string: String, typeIdentifier: ListLabelTypeListStringLabelSchemaTypeIdentifier?, version: String?) {
        self.offset = offset
        self.presetIdentifier = presetIdentifier
        self.scale = scale
        self.string = string
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ListLabelTypeListStringLabelSchema convenience initializers and mutators

public extension ListLabelTypeListStringLabelSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListLabelTypeListStringLabelSchema.self, from: data)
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
        offset: Double?? = nil,
        presetIdentifier: String?? = nil,
        scale: Double?? = nil,
        string: String? = nil,
        typeIdentifier: ListLabelTypeListStringLabelSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ListLabelTypeListStringLabelSchema {
        return ListLabelTypeListStringLabelSchema(
            offset: offset ?? self.offset,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            scale: scale ?? self.scale,
            string: string ?? self.string,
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
