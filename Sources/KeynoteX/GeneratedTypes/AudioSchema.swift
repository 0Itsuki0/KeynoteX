import Foundation

/// A sound attached to a slide.
///
/// An audio object has no visible size of its own; it appears as a fixed-size icon, so
/// Keynote ignores the size in `geometry` and only uses the position.
///
/// This type includes the properties of `CanvasObject`, as does every other type that adopts
/// it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Audio for full
/// documentation.
// MARK: - AudioSchema
public struct AudioSchema: Codable, Hashable, Equatable, Sendable {
    /// A Boolean value that indicates whether the object's width-to-height ratio is locked when
    /// the object resizes. The lock doesn't constrain the `geometry` property. If this property
    /// is absent, images, movies, and groups default to `true`, and other objects to `false`.
    public var aspectRatioLocked: Bool?
    /// The accessibility description for the object, read aloud by assistive technologies such
    /// as VoiceOver.
    public var description: String?
    /// The object's position and size. If this value is absent, Keynote places the object
    /// automatically, with a default position and size for its kind.
    @Indirect public var geometry: GeometrySchema?
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// A Boolean value that indicates whether to treat the audio as recorded into the document
    /// rather than imported as a sound file. Recorded audio can't loop back and forth, and
    /// instead plays from beginning to end: when this value is `true`, a Loop Back and Forth
    /// setting is replaced with no looping.
    public var nativeAudioRecording: Bool?
    /// The playback settings for the audio, such as volume, start and end trim times, looping,
    /// and whether playback continues across slides.
    @Indirect public var playbackOptions: PlaybackOptionsSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The resource that contains the audio data. If the resource isn't playable on the device,
    /// has no audio track, or contains video, the object has no effect.
    @Indirect public var resource: ResourceSchema
    public let typeIdentifier: AudioSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case description = "description"
        case geometry = "geometry"
        case identifier = "identifier"
        case nativeAudioRecording = "native_audio_recording"
        case playbackOptions = "playback_options"
        case presetIdentifier = "preset_identifier"
        case resource = "resource"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, description: String?, geometry: GeometrySchema?, identifier: String?, nativeAudioRecording: Bool?, playbackOptions: PlaybackOptionsSchema, presetIdentifier: String?, resource: ResourceSchema, typeIdentifier: AudioSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.description = description
        self.geometry = geometry
        self.identifier = identifier
        self.nativeAudioRecording = nativeAudioRecording
        self.playbackOptions = playbackOptions
        self.presetIdentifier = presetIdentifier
        self.resource = resource
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: AudioSchema convenience initializers and mutators

public extension AudioSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(AudioSchema.self, from: data)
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
        aspectRatioLocked: Bool?? = nil,
        description: String?? = nil,
        geometry: GeometrySchema?? = nil,
        identifier: String?? = nil,
        nativeAudioRecording: Bool?? = nil,
        playbackOptions: PlaybackOptionsSchema? = nil,
        presetIdentifier: String?? = nil,
        resource: ResourceSchema? = nil,
        typeIdentifier: AudioSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> AudioSchema {
        return AudioSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            identifier: identifier ?? self.identifier,
            nativeAudioRecording: nativeAudioRecording ?? self.nativeAudioRecording,
            playbackOptions: playbackOptions ?? self.playbackOptions,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            resource: resource ?? self.resource,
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
