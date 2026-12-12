import Foundation

/// An object with only the properties of title owning.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `TitleOwning`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `TitleOwning`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericTitleOwning for
/// full documentation.
// MARK: - GenericTitleOwningSchema
public struct GenericTitleOwningSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    public let typeIdentifier: GenericTitleOwningSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case title = "title"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, title: LabelSchema?, typeIdentifier: GenericTitleOwningSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.title = title
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GenericTitleOwningSchema convenience initializers and mutators

public extension GenericTitleOwningSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericTitleOwningSchema.self, from: data)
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
        presetIdentifier: String?? = nil,
        title: LabelSchema?? = nil,
        typeIdentifier: GenericTitleOwningSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GenericTitleOwningSchema {
        return GenericTitleOwningSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            title: title ?? self.title,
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
