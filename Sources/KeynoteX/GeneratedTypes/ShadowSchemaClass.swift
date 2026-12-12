import Foundation

/// A contact shadow, cast by a light directly above the object.
///
/// A curved shadow, cast as though the object were curled.
///
/// A drop shadow, cast from above the plane of the document.
// MARK: - ShadowSchemaClass
public struct ShadowSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var contactShadow: ContactShadowSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ShadowTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of `Shadow` is 1.1.
    public var version: String?
    @Indirect public var curvedShadow: CurvedShadowSchema?
    @Indirect public var dropShadow: DropShadowSchema?

    public enum CodingKeys: String, CodingKey {
        case contactShadow = "contactShadow"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case curvedShadow = "curvedShadow"
        case dropShadow = "dropShadow"
    }

    public init(contactShadow: ContactShadowSchema?, presetIdentifier: String?, typeIdentifier: ShadowTypeIdentifier?, version: String?, curvedShadow: CurvedShadowSchema?, dropShadow: DropShadowSchema?) {
        self.contactShadow = contactShadow
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.curvedShadow = curvedShadow
        self.dropShadow = dropShadow
    }
}

// MARK: ShadowSchemaClass convenience initializers and mutators

public extension ShadowSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ShadowSchemaClass.self, from: data)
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
        contactShadow: ContactShadowSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ShadowTypeIdentifier?? = nil,
        version: String?? = nil,
        curvedShadow: CurvedShadowSchema?? = nil,
        dropShadow: DropShadowSchema?? = nil
    ) -> ShadowSchemaClass {
        return ShadowSchemaClass(
            contactShadow: contactShadow ?? self.contactShadow,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            curvedShadow: curvedShadow ?? self.curvedShadow,
            dropShadow: dropShadow ?? self.dropShadow
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
