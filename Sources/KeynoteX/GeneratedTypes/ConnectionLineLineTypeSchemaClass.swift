import Foundation

/// A route that makes right-angle turns and passes through this position, though not
/// necessarily with a corner there.
///
/// A position partway between the ends is usually passed straight through by the reader.
///
/// A route that bows between the ends and passes through this position.
// MARK: - ConnectionLineLineTypeSchemaClass
public struct ConnectionLineLineTypeSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var corner: PositionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ConnectionLineLineTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var curved: PositionSchema?

    public enum CodingKeys: String, CodingKey {
        case corner = "corner"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case curved = "curved"
    }

    public init(corner: PositionSchema?, presetIdentifier: String?, typeIdentifier: ConnectionLineLineTypeSchemaTypeIdentifier?, version: String?, curved: PositionSchema?) {
        self.corner = corner
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.curved = curved
    }
}

// MARK: ConnectionLineLineTypeSchemaClass convenience initializers and mutators

public extension ConnectionLineLineTypeSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ConnectionLineLineTypeSchemaClass.self, from: data)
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
        corner: PositionSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ConnectionLineLineTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        curved: PositionSchema?? = nil
    ) -> ConnectionLineLineTypeSchemaClass {
        return ConnectionLineLineTypeSchemaClass(
            corner: corner ?? self.corner,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            curved: curved ?? self.curved
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
