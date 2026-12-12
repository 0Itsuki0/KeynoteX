import Foundation

/// The properties for defining an optional caption an object can display.
///
/// `shape`, `textbox`, `image`, `movie`, `group`, `table`, and every chart type adopt them.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/CaptionOwning for full
/// documentation.
///
/// An object with only the properties of caption owning.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `CaptionOwning`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `CaptionOwning`.
// MARK: - CaptionOwningSchema
public struct CaptionOwningSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var genericCaptionOwning: GenericCaptionOwningSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: CaptionOwningSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case genericCaptionOwning = "genericCaptionOwning"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(genericCaptionOwning: GenericCaptionOwningSchema, presetIdentifier: String?, typeIdentifier: CaptionOwningSchemaTypeIdentifier?, version: String?) {
        self.genericCaptionOwning = genericCaptionOwning
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: CaptionOwningSchema convenience initializers and mutators

public extension CaptionOwningSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CaptionOwningSchema.self, from: data)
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
        genericCaptionOwning: GenericCaptionOwningSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: CaptionOwningSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> CaptionOwningSchema {
        return CaptionOwningSchema(
            genericCaptionOwning: genericCaptionOwning ?? self.genericCaptionOwning,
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
