import Foundation

/// The numbering format for this level, such as numeric, Roman, or alphabetic. The default
/// is a decimal number.
///
/// A format for numbers, such as those in a numbered list.
///
/// Not every combination of `kind`, `upper`, `formal`, and `format` exists; an unsupported
/// combination falls back to a plain number followed by a period.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/NumberFormatType for
/// full documentation.
// MARK: - NumberFormatTypeSchema
public struct NumberFormatTypeSchema: Codable, Hashable, Equatable, Sendable {
    /// Whether to use the formal ideographic form, which applies only to the `japanese`,
    /// `simplified_chinese`, and `traditional_chinese` kinds; every other kind requires `false`.
    /// The default is `false`.
    public var formal: Bool?
    /// The decoration around the number: `decimal` for a trailing period, `paren` for a trailing
    /// parenthesis, `double_paren` for enclosing parentheses, `circled` (`numeric` kind only),
    /// or `standard` (`hebrew_biblical` kind only). The default is `decimal`.
    public var format: NumberFormatTypeFormatSchema?
    /// The numbering system used for the label, such as Western digits, Roman numerals, Latin
    /// letters, or a Japanese, Chinese, Korean, Arabic, or Hebrew system. The default is
    /// `numeric`.
    public var kind: NumberFormatTypeKindSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: NumberFormatTypeSchemaTypeIdentifier?
    /// Whether to use uppercase, which applies only to the `roman` and `alpha` kinds; every
    /// other kind requires `false`. The default is `false`.
    public var upper: Bool?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case formal = "formal"
        case format = "format"
        case kind = "kind"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case upper = "upper"
        case version = "version"
    }

    public init(formal: Bool?, format: NumberFormatTypeFormatSchema?, kind: NumberFormatTypeKindSchema?, presetIdentifier: String?, typeIdentifier: NumberFormatTypeSchemaTypeIdentifier?, upper: Bool?, version: String?) {
        self.formal = formal
        self.format = format
        self.kind = kind
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.upper = upper
        self.version = version
    }
}

// MARK: NumberFormatTypeSchema convenience initializers and mutators

public extension NumberFormatTypeSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(NumberFormatTypeSchema.self, from: data)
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
        formal: Bool?? = nil,
        format: NumberFormatTypeFormatSchema?? = nil,
        kind: NumberFormatTypeKindSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: NumberFormatTypeSchemaTypeIdentifier?? = nil,
        upper: Bool?? = nil,
        version: String?? = nil
    ) -> NumberFormatTypeSchema {
        return NumberFormatTypeSchema(
            formal: formal ?? self.formal,
            format: format ?? self.format,
            kind: kind ?? self.kind,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            upper: upper ?? self.upper,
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
