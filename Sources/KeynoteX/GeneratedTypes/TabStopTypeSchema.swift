import Foundation

/// The tab stops for the paragraph.
///
/// A tab stop.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/TabStopType for full
/// documentation.
// MARK: - TabStopTypeSchema
public struct TabStopTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// The alignment of the tab stop; the default is `left`.
    public var kind: TabStopTypeTabAlignmentKindTypeSchema?
    /// The string shown in the space before the tab stop (for example, a period for a dotted
    /// leader). The default is a single space (a plain gap), so a value of `" "` is equivalent
    /// to omitting the property.
    public var leader: String?
    /// The position of the tab stop, in points. Use a position greater than 0; a tab stop at `0`
    /// or less is accepted but is dropped the next time the document is opened.
    public var position: Double
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TabStopTypeSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case kind = "kind"
        case leader = "leader"
        case position = "position"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(kind: TabStopTypeTabAlignmentKindTypeSchema?, leader: String?, position: Double, presetIdentifier: String?, typeIdentifier: TabStopTypeSchemaTypeIdentifier?, version: String?) {
        self.kind = kind
        self.leader = leader
        self.position = position
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TabStopTypeSchema convenience initializers and mutators

public extension TabStopTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TabStopTypeSchema.self, from: data)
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
        kind: TabStopTypeTabAlignmentKindTypeSchema?? = nil,
        leader: String?? = nil,
        position: Double? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TabStopTypeSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TabStopTypeSchema {
        return TabStopTypeSchema(
            kind: kind ?? self.kind,
            leader: leader ?? self.leader,
            position: position ?? self.position,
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
