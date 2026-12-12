import Foundation

/// Not used. It stands for the line meeting the object's outline, at the position given
/// here.
///
/// Not used. It stands for the line meeting a point not tied to the object's outline, at the
/// position given here.
// MARK: - ConnectionLineEndAnchorMagnetSchemaClass
public struct ConnectionLineEndAnchorMagnetSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var edge: PositionSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ConnectionLineEndAnchorMagnetSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var floating: PositionSchema?

    public enum CodingKeys: String, CodingKey {
        case edge = "edge"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case floating = "floating"
    }

    public init(edge: PositionSchema?, presetIdentifier: String?, typeIdentifier: ConnectionLineEndAnchorMagnetSchemaTypeIdentifier?, version: String?, floating: PositionSchema?) {
        self.edge = edge
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.floating = floating
    }
}

// MARK: ConnectionLineEndAnchorMagnetSchemaClass convenience initializers and mutators

public extension ConnectionLineEndAnchorMagnetSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ConnectionLineEndAnchorMagnetSchemaClass.self, from: data)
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
        edge: PositionSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ConnectionLineEndAnchorMagnetSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        floating: PositionSchema?? = nil
    ) -> ConnectionLineEndAnchorMagnetSchemaClass {
        return ConnectionLineEndAnchorMagnetSchemaClass(
            edge: edge ?? self.edge,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            floating: floating ?? self.floating
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
