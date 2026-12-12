import Foundation

/// The layout overrides, such as insets and columns, for the label's text. If it's absent,
/// the theme's text layout settings are used.
///
/// The text layout properties of a shape style or a column of text.
///
/// An omitted property is inherited from the preset named by `preset_identifier`; otherwise,
/// it's inherited from the shape or text box style's preset or, for a column style, from the
/// style named by `parent`. Anything still unset takes the property's built-in default, and
/// a `null` clears it instead.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/LayoutProperties for
/// full documentation.
///
/// Layout overrides, such as insets and columns, for the shape's text.
///
/// Layout overrides, such as insets and columns, for the text box's text.
///
/// A set of properties defining how text is laid out inside the shape: padding, columns, and
/// vertical alignment. It's absent when the style sets none of these.
// MARK: - LayoutPropertiesSchema
public struct LayoutPropertiesSchema: Codable, Hashable, Equatable, Sendable {
    public var columns: Columns?
    public var continuous: Bool?
    @Indirect public var margins: InsetsSchema?
    @Indirect public var padding: InsetsSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var shrinkToFit: Bool?
    public var typeIdentifier: LayoutPropertiesSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var verticalAlignment: VerticalAlignmentTypeSchema?
    public var verticalText: Bool?
    public var writingDirection: WritingDirectionTypeSchema?

    public enum CodingKeys: String, CodingKey {
        case columns = "columns"
        case continuous = "continuous"
        case margins = "margins"
        case padding = "padding"
        case presetIdentifier = "preset_identifier"
        case shrinkToFit = "shrink_to_fit"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case verticalAlignment = "vertical_alignment"
        case verticalText = "vertical_text"
        case writingDirection = "writing_direction"
    }

    public init(columns: Columns?, continuous: Bool?, margins: InsetsSchema?, padding: InsetsSchema?, presetIdentifier: String?, shrinkToFit: Bool?, typeIdentifier: LayoutPropertiesSchemaTypeIdentifier?, version: String?, verticalAlignment: VerticalAlignmentTypeSchema?, verticalText: Bool?, writingDirection: WritingDirectionTypeSchema?) {
        self.columns = columns
        self.continuous = continuous
        self.margins = margins
        self.padding = padding
        self.presetIdentifier = presetIdentifier
        self.shrinkToFit = shrinkToFit
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.verticalAlignment = verticalAlignment
        self.verticalText = verticalText
        self.writingDirection = writingDirection
    }
}

// MARK: LayoutPropertiesSchema convenience initializers and mutators

public extension LayoutPropertiesSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(LayoutPropertiesSchema.self, from: data)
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
        columns: Columns?? = nil,
        continuous: Bool?? = nil,
        margins: InsetsSchema?? = nil,
        padding: InsetsSchema?? = nil,
        presetIdentifier: String?? = nil,
        shrinkToFit: Bool?? = nil,
        typeIdentifier: LayoutPropertiesSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        verticalAlignment: VerticalAlignmentTypeSchema?? = nil,
        verticalText: Bool?? = nil,
        writingDirection: WritingDirectionTypeSchema?? = nil
    ) -> LayoutPropertiesSchema {
        return LayoutPropertiesSchema(
            columns: columns ?? self.columns,
            continuous: continuous ?? self.continuous,
            margins: margins ?? self.margins,
            padding: padding ?? self.padding,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            shrinkToFit: shrinkToFit ?? self.shrinkToFit,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            verticalAlignment: verticalAlignment ?? self.verticalAlignment,
            verticalText: verticalText ?? self.verticalText,
            writingDirection: writingDirection ?? self.writingDirection
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
