import Foundation

/// A solid color fill.
///
/// A gradient fill, either linear or radial.
///
/// An image fill, with optional scale and tint.
// MARK: - CharacterFillClass
public struct CharacterFillClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var color: ColorSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: CharacterFillTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var gradient: FillGradientSchema?
    @Indirect public var image: FillImageFillSchema?

    public enum CodingKeys: String, CodingKey {
        case color = "color"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case gradient = "gradient"
        case image = "image"
    }

    public init(color: ColorSchema?, presetIdentifier: String?, typeIdentifier: CharacterFillTypeIdentifier?, version: String?, gradient: FillGradientSchema?, image: FillImageFillSchema?) {
        self.color = color
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.gradient = gradient
        self.image = image
    }
}

// MARK: CharacterFillClass convenience initializers and mutators

public extension CharacterFillClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(CharacterFillClass.self, from: data)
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
        color: ColorSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: CharacterFillTypeIdentifier?? = nil,
        version: String?? = nil,
        gradient: FillGradientSchema?? = nil,
        image: FillImageFillSchema?? = nil
    ) -> CharacterFillClass {
        return CharacterFillClass(
            color: color ?? self.color,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            gradient: gradient ?? self.gradient,
            image: image ?? self.image
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
