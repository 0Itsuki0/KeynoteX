import Foundation

/// The playback settings for the audio, such as volume, start and end trim times, looping,
/// and whether playback continues across slides.
///
/// Options controlling playback of media.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/PlaybackOptions for
/// full documentation.
///
/// Playback settings for the movie, such as volume, start and end trim times, looping, and
/// whether playback continues across slides.
// MARK: - PlaybackOptionsSchema
public struct PlaybackOptionsSchema: Codable, Hashable, Equatable, Sendable {
    /// The playback end time. If it's absent, later than the end of the media, or earlier than
    /// `start_time`, playback continues to the end of the media.
    @Indirect public var endTime: DurationSchema?
    /// How playback repeats after reaching the end time.
    public var loopOption: PlaybackOptionsLoopOptionSchema?
    /// Whether the media plays across slides.
    public var playsAcrossSlides: Bool?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The playback start time. If it's absent, negative, or later than the end of the media,
    /// playback starts at the beginning.
    @Indirect public var startTime: DurationSchema?
    public let typeIdentifier: PlaybackOptionsSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    /// The audio volume for playback, where 0.0 is silent and 1.0 is full volume. Validation:
    /// minimum value `0`, maximum value `1`.
    public var volume: Double?

    public enum CodingKeys: String, CodingKey {
        case endTime = "end_time"
        case loopOption = "loop_option"
        case playsAcrossSlides = "plays_across_slides"
        case presetIdentifier = "preset_identifier"
        case startTime = "start_time"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case volume = "volume"
    }

    public init(endTime: DurationSchema?, loopOption: PlaybackOptionsLoopOptionSchema?, playsAcrossSlides: Bool?, presetIdentifier: String?, startTime: DurationSchema?, typeIdentifier: PlaybackOptionsSchemaTypeIdentifier?, version: String?, volume: Double?) {
        self.endTime = endTime
        self.loopOption = loopOption
        self.playsAcrossSlides = playsAcrossSlides
        self.presetIdentifier = presetIdentifier
        self.startTime = startTime
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.volume = volume
    }
}

// MARK: PlaybackOptionsSchema convenience initializers and mutators

public extension PlaybackOptionsSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PlaybackOptionsSchema.self, from: data)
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
        endTime: DurationSchema?? = nil,
        loopOption: PlaybackOptionsLoopOptionSchema?? = nil,
        playsAcrossSlides: Bool?? = nil,
        presetIdentifier: String?? = nil,
        startTime: DurationSchema?? = nil,
        typeIdentifier: PlaybackOptionsSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        volume: Double?? = nil
    ) -> PlaybackOptionsSchema {
        return PlaybackOptionsSchema(
            endTime: endTime ?? self.endTime,
            loopOption: loopOption ?? self.loopOption,
            playsAcrossSlides: playsAcrossSlides ?? self.playsAcrossSlides,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            startTime: startTime ?? self.startTime,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            volume: volume ?? self.volume
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
