import Foundation

/// The playback end time. If it's absent, later than the end of the media, or earlier than
/// `start_time`, playback continues to the end of the media.
///
/// A length of time.
///
/// The only representation is a number of seconds.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Duration for full
/// documentation.
///
/// The playback start time. If it's absent, negative, or later than the end of the media,
/// playback starts at the beginning.
///
/// A time, limited to the movie's duration, used to determine which frame of the movie is
/// shown when the movie isn't playing. The default is 0, the first frame, which is also used
/// for a negative or otherwise unusable time.
///
/// A length of time in seconds.
// MARK: - DurationSchema
public struct DurationSchema: Codable, Hashable, Equatable, Sendable {
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var seconds: Double
    public var typeIdentifier: DurationSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case presetIdentifier = "preset_identifier"
        case seconds = "seconds"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(presetIdentifier: String?, seconds: Double, typeIdentifier: DurationSchemaTypeIdentifier?, version: String?) {
        self.presetIdentifier = presetIdentifier
        self.seconds = seconds
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: DurationSchema convenience initializers and mutators

public extension DurationSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(DurationSchema.self, from: data)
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
        seconds: Double? = nil,
        typeIdentifier: DurationSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> DurationSchema {
        return DurationSchema(
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            seconds: seconds ?? self.seconds,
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
