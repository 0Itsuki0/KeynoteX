import Foundation

/// The resource containing the image fill's data.
///
/// The data used for image, movie, and audio media, and for image fills and image bullets.
///
/// Resources can be carried inline (`base64_encoded`), which makes the JSON self-contained,
/// or refer to files stored alongside the JSON in the archive (`indirect`), which keeps
/// large assets out of the JSON but can be read only when those files are present. What
/// happens when bytes can't be read (an `indirect` name that matches no file, or a
/// `base64_encoded` string that isn't valid Base64) depends on where the resource is used.
/// An image, movie, or audio object whose media can't be read is dropped with a warning,
/// though a `Movie.poster_image` that can't be read doesn't drop the movie. Such an object
/// placed inline in the text of a text box or shape removes the whole text box or shape,
/// including all of its text, and so does an image bullet in that text. An image fill in a
/// `SlideLayout.background` removes that whole layout, and one anywhere else is left out. An
/// image bullet or such an object in a slide's presenter notes (`Slide.note`), or an image
/// bullet in a list style in `Presentation.stylesheet`, stops the document from loading.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Resource for full
/// documentation.
///
/// The resource that contains the audio data. If the resource isn't playable on the device,
/// has no audio track, or contains video, the object has no effect.
///
/// The resource containing the image's data. The resource data must decode to a single-frame
/// image; use `Movie` for multi-frame images. A multi-frame animated image, such as an
/// animated GIF, is rejected and the object is dropped. When Keynote writes an image changed
/// with Adjust Image, the resource holds the image with those changes applied, not the
/// original.
///
/// The resource containing the data for the movie's poster image. The poster image is shown
/// when the movie isn't playing; this resource is used only as a fallback when a poster
/// image can't be generated from `poster_time`.
///
/// The resource containing the movie's data. The resource must decode to a multi-frame
/// animated image or to a movie with a video track, playable on the device where the file is
/// imported; if not, the object is skipped.
///
/// The resource containing the image's data.
///
/// Data carried inline in the resource.
///
/// Data stored in a separate file, identified by name rather than carried in the resource.
// MARK: - ResourceSchema
public struct ResourceSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var base64Encoded: ResourceBase64EncodedResourceSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ResourceSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var resourceIndirect: ResourceIndirectResourceSchema?

    public enum CodingKeys: String, CodingKey {
        case base64Encoded = "base64_encoded"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case resourceIndirect = "indirect"
    }

    public init(base64Encoded: ResourceBase64EncodedResourceSchema?, presetIdentifier: String?, typeIdentifier: ResourceSchemaTypeIdentifier?, version: String?, resourceIndirect: ResourceIndirectResourceSchema?) {
        self.base64Encoded = base64Encoded
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.resourceIndirect = resourceIndirect
    }
}

// MARK: ResourceSchema convenience initializers and mutators

public extension ResourceSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ResourceSchema.self, from: data)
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
        base64Encoded: ResourceBase64EncodedResourceSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ResourceSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        resourceIndirect: ResourceIndirectResourceSchema?? = nil
    ) -> ResourceSchema {
        return ResourceSchema(
            base64Encoded: base64Encoded ?? self.base64Encoded,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            resourceIndirect: resourceIndirect ?? self.resourceIndirect
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
