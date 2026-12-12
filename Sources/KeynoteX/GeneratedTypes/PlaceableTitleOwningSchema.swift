import Foundation

/// The properties for defining a title an object can display, positioned above or below the
/// object.
///
/// They extend `TitleOwning` and are used by objects whose title is a free-standing label.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/PlaceableTitleOwning
/// for full documentation.
///
/// A stand-in for an object with a free-standing title label, when the reader doesn't
/// recognize its kind.
///
/// Every set of shared properties has one, to stand in for an object when the reader doesn't
/// recognize its kind. Nothing in the format has the type `PlaceableTitleOwning`, though, so
/// this object never appears in a document; its properties appear only as part of the types
/// that adopt `PlaceableTitleOwning`.
// MARK: - PlaceableTitleOwningSchema
public struct PlaceableTitleOwningSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var genericPlaceableTitleOwning: GenericPlaceableTitleOwningSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: PlaceableTitleOwningSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case genericPlaceableTitleOwning = "genericPlaceableTitleOwning"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(genericPlaceableTitleOwning: GenericPlaceableTitleOwningSchema, presetIdentifier: String?, typeIdentifier: PlaceableTitleOwningSchemaTypeIdentifier?, version: String?) {
        self.genericPlaceableTitleOwning = genericPlaceableTitleOwning
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: PlaceableTitleOwningSchema convenience initializers and mutators

public extension PlaceableTitleOwningSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PlaceableTitleOwningSchema.self, from: data)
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
        genericPlaceableTitleOwning: GenericPlaceableTitleOwningSchema? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: PlaceableTitleOwningSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> PlaceableTitleOwningSchema {
        return PlaceableTitleOwningSchema(
            genericPlaceableTitleOwning: genericPlaceableTitleOwning ?? self.genericPlaceableTitleOwning,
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
