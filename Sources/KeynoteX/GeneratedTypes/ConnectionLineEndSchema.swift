import Foundation

/// The head end of the connection line.
///
/// One end of a connection line.
///
/// `end_point` is effectively required: if a line's `tail` or `head` leaves it out, the line
/// is dropped, even if that end supplies an `anchor`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ConnectionLine.End for
/// full documentation.
///
/// The tail end of the connection line.
// MARK: - ConnectionLineEndSchema
public struct ConnectionLineEndSchema: Codable, Hashable, Equatable, Sendable {
    /// The object this end attaches to. If it's absent, the end is unattached and stays at
    /// `end_point`.
    @Indirect public var anchor: ConnectionLineEndAnchorSchema?
    /// Where this end of the line stops, unless `anchor` attaches it to an object. Although it's
    /// marked optional, omitting it drops the whole line, even when `anchor` is present. For an
    /// attached end, give the object's center, so a curved line bows where its `line_type` puts
    /// it.
    @Indirect public var endPoint: PositionSchema?
    /// The decoration shown at this end of the connection line, such as an arrowhead. The
    /// default is `none`.
    public var lineEnd: LineEndSchema?
    /// When anchored, the size of the gap between the edge of the connected object and the start
    /// of the connection line, measured along the path in points. Defaults to 0, so the line
    /// begins at the edge of the connected object.
    public var outset: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ConnectionLineEndSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case anchor = "anchor"
        case endPoint = "end_point"
        case lineEnd = "line_end"
        case outset = "outset"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(anchor: ConnectionLineEndAnchorSchema?, endPoint: PositionSchema?, lineEnd: LineEndSchema?, outset: Double?, presetIdentifier: String?, typeIdentifier: ConnectionLineEndSchemaTypeIdentifier?, version: String?) {
        self.anchor = anchor
        self.endPoint = endPoint
        self.lineEnd = lineEnd
        self.outset = outset
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ConnectionLineEndSchema convenience initializers and mutators

public extension ConnectionLineEndSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ConnectionLineEndSchema.self, from: data)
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
        anchor: ConnectionLineEndAnchorSchema?? = nil,
        endPoint: PositionSchema?? = nil,
        lineEnd: LineEndSchema?? = nil,
        outset: Double?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ConnectionLineEndSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ConnectionLineEndSchema {
        return ConnectionLineEndSchema(
            anchor: anchor ?? self.anchor,
            endPoint: endPoint ?? self.endPoint,
            lineEnd: lineEnd ?? self.lineEnd,
            outset: outset ?? self.outset,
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
