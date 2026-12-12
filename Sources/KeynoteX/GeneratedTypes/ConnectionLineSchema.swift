import Foundation

/// A line drawn from its tail end to its head end, each of which can attach to another
/// object.
///
/// The route comes from `tail`, `head`, and (for a curved or corner line) the control
/// position carried by `line_type`. Because the line's position and size follow from the
/// route, `geometry` only transforms the supplied end points and control position, and is
/// omitted when Keynote writes out a connection line.
///
/// This type includes the properties of `CanvasObject`, as does every other type that adopts
/// it.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ConnectionLine for
/// full documentation.
// MARK: - ConnectionLineSchema
public struct ConnectionLineSchema: Codable, Hashable, Equatable, Sendable {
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
    /// The head end of the connection line.
    @Indirect public var head: ConnectionLineEndSchema
    /// An identifier for this object that other objects use to refer to it. This identifier must
    /// be unique across the whole document.
    public var identifier: String?
    /// The routing style of the connection line.
    public var lineType: ConnectionLineLineTypeSchema?
    /// The opacity of the connection line, in the range `0` to `1`.
    public var opacity: Double?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The reflection shown for the connection line.
    @Indirect public var reflection: ReflectionSchema?
    public var shadow: Shadow?
    /// The stroke used to draw the connection line.
    public var stroke: StrokeSchema?
    /// The tail end of the connection line.
    @Indirect public var tail: ConnectionLineEndSchema
    public var typeIdentifier: ConnectionLineSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case aspectRatioLocked = "aspect_ratio_locked"
        case description = "description"
        case geometry = "geometry"
        case head = "head"
        case identifier = "identifier"
        case lineType = "line_type"
        case opacity = "opacity"
        case presetIdentifier = "preset_identifier"
        case reflection = "reflection"
        case shadow = "shadow"
        case stroke = "stroke"
        case tail = "tail"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(aspectRatioLocked: Bool?, description: String?, geometry: GeometrySchema?, head: ConnectionLineEndSchema, identifier: String?, lineType: ConnectionLineLineTypeSchema?, opacity: Double?, presetIdentifier: String?, reflection: ReflectionSchema?, shadow: Shadow?, stroke: StrokeSchema?, tail: ConnectionLineEndSchema, typeIdentifier: ConnectionLineSchemaTypeIdentifier?, version: String?) {
        self.aspectRatioLocked = aspectRatioLocked
        self.description = description
        self.geometry = geometry
        self.head = head
        self.identifier = identifier
        self.lineType = lineType
        self.opacity = opacity
        self.presetIdentifier = presetIdentifier
        self.reflection = reflection
        self.shadow = shadow
        self.stroke = stroke
        self.tail = tail
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ConnectionLineSchema convenience initializers and mutators

public extension ConnectionLineSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ConnectionLineSchema.self, from: data)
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
        head: ConnectionLineEndSchema? = nil,
        identifier: String?? = nil,
        lineType: ConnectionLineLineTypeSchema?? = nil,
        opacity: Double?? = nil,
        presetIdentifier: String?? = nil,
        reflection: ReflectionSchema?? = nil,
        shadow: Shadow?? = nil,
        stroke: StrokeSchema?? = nil,
        tail: ConnectionLineEndSchema? = nil,
        typeIdentifier: ConnectionLineSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ConnectionLineSchema {
        return ConnectionLineSchema(
            aspectRatioLocked: aspectRatioLocked ?? self.aspectRatioLocked,
            description: description ?? self.description,
            geometry: geometry ?? self.geometry,
            head: head ?? self.head,
            identifier: identifier ?? self.identifier,
            lineType: lineType ?? self.lineType,
            opacity: opacity ?? self.opacity,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            reflection: reflection ?? self.reflection,
            shadow: shadow ?? self.shadow,
            stroke: stroke ?? self.stroke,
            tail: tail ?? self.tail,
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
