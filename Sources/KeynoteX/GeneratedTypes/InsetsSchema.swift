import Foundation

/// The margins, in points, between the edges of the text container and the column layout
/// inside it. They apply only to column layout; for the inset applied to any text container,
/// see `padding`.
///
/// Space reserved along each edge of an area, in points.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Insets for full
/// documentation.
///
/// The space, in points, between the edges of the text container and the text laid out
/// inside it, on all four edges. Unlike `margins`, which position the column layout within
/// the container's text area, padding insets that whole text area and applies to any text
/// container.
///
/// The inset of the cell's content from the cell's edges, in points (top, leading, bottom,
/// and trailing).
// MARK: - InsetsSchema
public struct InsetsSchema: Codable, Hashable, Equatable, Sendable {
    /// The bottom inset, in points, in the range `0` to `50000000`. Validation: minimum value
    /// `0`, maximum value `50000000`.
    public var bottom: Double?
    /// The left inset, in points, in the range `0` to `50000000`. Validation: minimum value `0`,
    /// maximum value `50000000`.
    public var insetsSchemaLeft: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The right inset, in points, in the range `0` to `50000000`. Validation: minimum value
    /// `0`, maximum value `50000000`.
    public var insetsSchemaRight: Double?
    /// The top inset, in points, in the range `0` to `50000000`. Validation: minimum value `0`,
    /// maximum value `50000000`.
    public var top: Double?
    public var typeIdentifier: InsetsSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case bottom = "bottom"
        case insetsSchemaLeft = "left"
        case presetIdentifier = "preset_identifier"
        case insetsSchemaRight = "right"
        case top = "top"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(bottom: Double?, insetsSchemaLeft: Double?, presetIdentifier: String?, insetsSchemaRight: Double?, top: Double?, typeIdentifier: InsetsSchemaTypeIdentifier?, version: String?) {
        self.bottom = bottom
        self.insetsSchemaLeft = insetsSchemaLeft
        self.presetIdentifier = presetIdentifier
        self.insetsSchemaRight = insetsSchemaRight
        self.top = top
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: InsetsSchema convenience initializers and mutators

public extension InsetsSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(InsetsSchema.self, from: data)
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
        bottom: Double?? = nil,
        insetsSchemaLeft: Double?? = nil,
        presetIdentifier: String?? = nil,
        insetsSchemaRight: Double?? = nil,
        top: Double?? = nil,
        typeIdentifier: InsetsSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> InsetsSchema {
        return InsetsSchema(
            bottom: bottom ?? self.bottom,
            insetsSchemaLeft: insetsSchemaLeft ?? self.insetsSchemaLeft,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            insetsSchemaRight: insetsSchemaRight ?? self.insetsSchemaRight,
            top: top ?? self.top,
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
