import Foundation

/// An image label.
///
/// A number label.
///
/// A text bullet.
// MARK: - ListLabelTypeSchemaClass
public struct ListLabelTypeSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var image: ListLabelTypeListImageLabelSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ListLabelTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var number: ListLabelTypeListNumberLabelSchema?
    @Indirect public var string: ListLabelTypeListStringLabelSchema?

    public enum CodingKeys: String, CodingKey {
        case image = "image"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case number = "number"
        case string = "string"
    }

    public init(image: ListLabelTypeListImageLabelSchema?, presetIdentifier: String?, typeIdentifier: ListLabelTypeSchemaTypeIdentifier?, version: String?, number: ListLabelTypeListNumberLabelSchema?, string: ListLabelTypeListStringLabelSchema?) {
        self.image = image
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.number = number
        self.string = string
    }
}

// MARK: ListLabelTypeSchemaClass convenience initializers and mutators

public extension ListLabelTypeSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ListLabelTypeSchemaClass.self, from: data)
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
        image: ListLabelTypeListImageLabelSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ListLabelTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        number: ListLabelTypeListNumberLabelSchema?? = nil,
        string: ListLabelTypeListStringLabelSchema?? = nil
    ) -> ListLabelTypeSchemaClass {
        return ListLabelTypeSchemaClass(
            image: image ?? self.image,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            number: number ?? self.number,
            string: string ?? self.string
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
