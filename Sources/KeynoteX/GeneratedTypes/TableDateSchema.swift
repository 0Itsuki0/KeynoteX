import Foundation

/// An absolute point in time.
///
/// Its time zone is implicitly UTC, and the reader determines the locale it's displayed in.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Date for full
/// documentation.
// MARK: - TableDateSchema
public struct TableDateSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The number of seconds, with fractional precision, since 1970-01-01 00:00:00 UTC. A
    /// negative value represents a date before 1970.
    public var timeIntervalSince1970: Double
    public let typeIdentifier: TableDateSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case timeIntervalSince1970 = "time_interval_since1970"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, timeIntervalSince1970: Double, typeIdentifier: TableDateSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.timeIntervalSince1970 = timeIntervalSince1970
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableDateSchema convenience initializers and mutators

public extension TableDateSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableDateSchema.self, from: data)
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
        timeIntervalSince1970: Double? = nil,
        typeIdentifier: TableDateSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableDateSchema {
        return TableDateSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            timeIntervalSince1970: timeIntervalSince1970 ?? self.timeIntervalSince1970,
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
