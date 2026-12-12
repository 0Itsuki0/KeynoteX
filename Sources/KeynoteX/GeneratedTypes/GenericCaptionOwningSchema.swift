import Foundation

/// An object with only the properties of caption owning.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `CaptionOwning`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `CaptionOwning`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericCaptionOwning
/// for full documentation.
// MARK: - GenericCaptionOwningSchema
public struct GenericCaptionOwningSchema: Codable, Hashable, Equatable, Sendable {
    /// The object's caption, which Keynote always places below the object. If a caption is off,
    /// you still write it out with `Label.is_visible` set to `false`, so having a value doesn't
    /// mean the caption shows.
    @Indirect public var caption: LabelSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: GenericCaptionOwningSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case caption = "caption"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(caption: LabelSchema?, presetIdentifier: String?, typeIdentifier: GenericCaptionOwningSchemaTypeIdentifier?, version: String?) {
        self.caption = caption
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GenericCaptionOwningSchema convenience initializers and mutators

public extension GenericCaptionOwningSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericCaptionOwningSchema.self, from: data)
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
        caption: LabelSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: GenericCaptionOwningSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GenericCaptionOwningSchema {
        return GenericCaptionOwningSchema(
            caption: caption ?? self.caption,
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
