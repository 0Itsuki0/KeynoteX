import Foundation

/// An object on a slide or slide layout, with slide-specific information about it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/SlideObject for full
/// documentation.
// MARK: - SlideObjectSchema
public struct SlideObjectSchema: Codable, Hashable, Equatable, Sendable {
    /// The placeholder text shown in the object while it's empty, such as “Title Text” or
    /// “Double-click to edit.” It stops showing as soon as the object has content of its own.
    public var instructionalText: String?
    /// Whether the object is locked to prevent editing. It's ignored when the document is read,
    /// so the object always opens unlocked.
    public var isLocked: Bool?
    /// The object itself, such as a shape, text box, image, movie, audio clip, table, chart,
    /// connection line, or group.
    @Indirect public var object: CanvasObjectSchema
    /// The placeholder the object acts as, predefined or tagged. Setting it marks the object as
    /// a placeholder. A tagged placeholder is always shown, and `PlaceholderDefinition` gives
    /// the restrictions on a predefined one. When several objects use the same predefined
    /// placeholder, only the first is kept and the rest are dropped from the slide without a
    /// warning.
    @Indirect public var placeholderInfo: SlideObjectPlaceholderInfoSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The source of the object. If it's absent, the object is treated as the slide's own. For
    /// the `layout` kind, the object's identifier is matched against the corresponding object in
    /// the layout the slide names; an identifier that matches nothing there creates a second,
    /// slide-owned copy alongside the layout's object.
    public var sourceKind: SlideObjectSourceKindSchema?
    public let typeIdentifier: SlideObjectSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case instructionalText = "instructional_text"
        case isLocked = "is_locked"
        case object = "object"
        case placeholderInfo = "placeholder_info"
        case presetIdentifier = "preset_identifier"
        case sourceKind = "source_kind"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(instructionalText: String?, isLocked: Bool?, object: CanvasObjectSchema, placeholderInfo: SlideObjectPlaceholderInfoSchema?, presetIdentifier: String?, sourceKind: SlideObjectSourceKindSchema?, typeIdentifier: SlideObjectSchemaTypeIdentifier?, version: String?) {
        self.instructionalText = instructionalText
        self.isLocked = isLocked
        self.object = object
        self.placeholderInfo = placeholderInfo
        self.presetIdentifier = presetIdentifier
        self.sourceKind = sourceKind
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: SlideObjectSchema convenience initializers and mutators

public extension SlideObjectSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(SlideObjectSchema.self, from: data)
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
        instructionalText: String?? = nil,
        isLocked: Bool?? = nil,
        object: CanvasObjectSchema? = nil,
        placeholderInfo: SlideObjectPlaceholderInfoSchema?? = nil,
        presetIdentifier: String?? = nil,
        sourceKind: SlideObjectSourceKindSchema?? = nil,
        typeIdentifier: SlideObjectSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> SlideObjectSchema {
        return SlideObjectSchema(
            instructionalText: instructionalText ?? self.instructionalText,
            isLocked: isLocked ?? self.isLocked,
            object: object ?? self.object,
            placeholderInfo: placeholderInfo ?? self.placeholderInfo,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            sourceKind: sourceKind ?? self.sourceKind,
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
