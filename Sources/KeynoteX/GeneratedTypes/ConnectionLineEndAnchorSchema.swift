import Foundation

/// The object this end attaches to. If it's absent, the end is unattached and stays at
/// `end_point`.
///
/// How one end of a connection line connects to another object.
///
/// The line stays connected as the other object moves. Anchors are resolved after the
/// enclosing list of objects is read, so the target may appear after the line.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ConnectionLine.End.Anchor
/// for full documentation.
// MARK: - ConnectionLineEndAnchorSchema
public struct ConnectionLineEndAnchorSchema: Codable, Hashable, Equatable, Sendable {
    /// Which point on the connected object this end attaches to.
    public var magnet: ConnectionLineEndAnchorMagnetSchema?
    /// The identifier of the object this end is connected to. The reference is resolved only
    /// among the connection line's siblings, not across the document, so the object must be a
    /// sibling of the connection line. It also can't be a connection line, a group, an audio
    /// clip, or a shape with a straight line path. If it can't be connected, this end is left
    /// unconnected at `ConnectionLine.End.end_point` and a warning is reported. An end connected
    /// to the object that fills the `title`, `body`, or `slide_number` placeholder, or a
    /// layout's `object` placeholder, is also left unconnected, but no warning is reported.
    public var objectID: String
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ConnectionLineEndAnchorSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case magnet = "magnet"
        case objectID = "object_id"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(magnet: ConnectionLineEndAnchorMagnetSchema?, objectID: String, presetIdentifier: String?, typeIdentifier: ConnectionLineEndAnchorSchemaTypeIdentifier?, version: String?) {
        self.magnet = magnet
        self.objectID = objectID
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ConnectionLineEndAnchorSchema convenience initializers and mutators

public extension ConnectionLineEndAnchorSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ConnectionLineEndAnchorSchema.self, from: data)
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
        magnet: ConnectionLineEndAnchorMagnetSchema?? = nil,
        objectID: String? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ConnectionLineEndAnchorSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ConnectionLineEndAnchorSchema {
        return ConnectionLineEndAnchorSchema(
            magnet: magnet ?? self.magnet,
            objectID: objectID ?? self.objectID,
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
