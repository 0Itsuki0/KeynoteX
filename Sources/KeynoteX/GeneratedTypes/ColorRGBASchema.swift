import Foundation

/// A color in an RGB-component color space, together with its alpha and an HDR headroom
/// value.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Color.RGBA for full
/// documentation.
// MARK: - ColorRGBASchema
public struct ColorRGBASchema: Codable, Hashable, Equatable, Sendable {
    /// The alpha (opacity) component, in the range `0` to `1`, where `0` is fully transparent
    /// and `1` is fully opaque. Validation: minimum value `0`, maximum value `1`.
    public var alpha: Double?
    /// The blue component, in the range `0` to `1`, expressed in the color space named by
    /// `color_space`. Validation: minimum value `0`, maximum value `1`.
    public var blue: Double?
    /// The RGB color space that the red, green, and blue components are expressed in.
    public var colorSpace: ColorRGBAColorSpaceSchema?
    /// The green component, in the range `0` to `1`, expressed in the color space named by
    /// `color_space`. Validation: minimum value `0`, maximum value `1`.
    public var green: Double?
    /// The color's own HDR headroom: how many times brighter than standard dynamic range (SDR)
    /// white it reaches. A value of `1` means an ordinary SDR color; `red`, `green`, and `blue`
    /// always describe its SDR appearance. If HDR can't be reproduced, this value is ignored and
    /// those components can be used unchanged. Validation: minimum value `1`, maximum value `16`.
    public var headroom: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The red component, in the range `0` to `1`, expressed in the color space named by
    /// `color_space`. Validation: minimum value `0`, maximum value `1`.
    public var red: Double?
    public var typeIdentifier: ColorRGBASchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out. The latest version of `Color.RGBA` is 1.1.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case alpha = "alpha"
        case blue = "blue"
        case colorSpace = "color_space"
        case green = "green"
        case headroom = "headroom"
        case presetIdentifier = "preset_identifier"
        case red = "red"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(alpha: Double?, blue: Double?, colorSpace: ColorRGBAColorSpaceSchema?, green: Double?, headroom: Double?, presetIdentifier: String?, red: Double?, typeIdentifier: ColorRGBASchemaTypeIdentifier?, version: String?) {
        self.alpha = alpha
        self.blue = blue
        self.colorSpace = colorSpace
        self.green = green
        self.headroom = headroom
        self.presetIdentifier = presetIdentifier
        self.red = red
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ColorRGBASchema convenience initializers and mutators

public extension ColorRGBASchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ColorRGBASchema.self, from: data)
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
        alpha: Double?? = nil,
        blue: Double?? = nil,
        colorSpace: ColorRGBAColorSpaceSchema?? = nil,
        green: Double?? = nil,
        headroom: Double?? = nil,
        presetIdentifier: String?? = nil,
        red: Double?? = nil,
        typeIdentifier: ColorRGBASchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ColorRGBASchema {
        return ColorRGBASchema(
            alpha: alpha ?? self.alpha,
            blue: blue ?? self.blue,
            colorSpace: colorSpace ?? self.colorSpace,
            green: green ?? self.green,
            headroom: headroom ?? self.headroom,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            red: red ?? self.red,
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
