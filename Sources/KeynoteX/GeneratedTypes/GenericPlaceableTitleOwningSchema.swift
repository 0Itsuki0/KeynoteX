import Foundation

/// A stand-in for an object with a free-standing title label, when the reader doesn't
/// recognize its kind.
///
/// Every set of shared properties has one, to stand in for an object when the reader doesn't
/// recognize its kind. Nothing in the format has the type `PlaceableTitleOwning`, though, so
/// this object never appears in a document; its properties appear only as part of the types
/// that adopt `PlaceableTitleOwning`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericPlaceableTitleOwning
/// for full documentation.
// MARK: - GenericPlaceableTitleOwningSchema
public struct GenericPlaceableTitleOwningSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The object's title.
    @Indirect public var title: LabelSchema?
    /// When `true`, the title appears above the object; when `false`, the title appears below
    /// the object, above the caption if there is one. Defaults to `true`. Keynote ignores this
    /// when the object has none, or when it's hidden with `Label.is_visible` set to `false`;
    /// Keynote places a hidden title above the object, where it appears when it shows again.
    public var titleIsPositionedOnTop: Bool?
    public let typeIdentifier: GenericPlaceableTitleOwningSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case title = "title"
        case titleIsPositionedOnTop = "title_is_positioned_on_top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, title: LabelSchema?, titleIsPositionedOnTop: Bool?, typeIdentifier: GenericPlaceableTitleOwningSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.title = title
        self.titleIsPositionedOnTop = titleIsPositionedOnTop
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GenericPlaceableTitleOwningSchema convenience initializers and mutators

public extension GenericPlaceableTitleOwningSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericPlaceableTitleOwningSchema.self, from: data)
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
        titleIsPositionedOnTop: Bool?? = nil,
        typeIdentifier: GenericPlaceableTitleOwningSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GenericPlaceableTitleOwningSchema {
        return GenericPlaceableTitleOwningSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            title: title ?? self.title,
            titleIsPositionedOnTop: titleIsPositionedOnTop ?? self.titleIsPositionedOnTop,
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
