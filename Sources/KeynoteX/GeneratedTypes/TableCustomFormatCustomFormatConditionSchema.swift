import Foundation

/// A conditional rule on a custom number format.
///
/// The rule swaps in a different `format_string` when the comparison of the cell value with
/// `condition_value` is true, for example, to show negative values in parentheses.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.CustomFormat.CustomFormatCondition
/// for full documentation.
// MARK: - TableCustomFormatCustomFormatConditionSchema
public struct TableCustomFormatCustomFormatConditionSchema: Codable, Hashable, Equatable, Sendable {
    /// The comparison operator (`equal`, `less_than`, `greater_than`, `less_than_or_equal_to`,
    /// or `greater_than_or_equal_to`) applied between the cell value and `condition_value`.
    public var conditionType: TableCustomFormatCustomFormatConditionConditionTypeSchema
    /// The numeric threshold the cell value is compared against using `condition_type` (for
    /// example, `0` to test for negative values).
    public var conditionValue: Double
    /// The format pattern applied when the condition is true. It uses the same syntax as
    /// `Table.CustomFormat.format_string`.
    public var formatString: String
    /// The precomputed parse details of `format_string`, used at render time when this condition
    /// is active. See `Table.CustomFormat.NumberFormatData`.
    @Indirect public var numberFormatData: TableCustomFormatNumberFormatDataSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: TableCustomFormatCustomFormatConditionSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case conditionType = "condition_type"
        case conditionValue = "condition_value"
        case formatString = "format_string"
        case numberFormatData = "number_format_data"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(conditionType: TableCustomFormatCustomFormatConditionConditionTypeSchema, conditionValue: Double, formatString: String, numberFormatData: TableCustomFormatNumberFormatDataSchema?, presetIdentifier: String?, typeIdentifier: TableCustomFormatCustomFormatConditionSchemaTypeIdentifier?, version: String?) {
        self.conditionType = conditionType
        self.conditionValue = conditionValue
        self.formatString = formatString
        self.numberFormatData = numberFormatData
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableCustomFormatCustomFormatConditionSchema convenience initializers and mutators

public extension TableCustomFormatCustomFormatConditionSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableCustomFormatCustomFormatConditionSchema.self, from: data)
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
        conditionType: TableCustomFormatCustomFormatConditionConditionTypeSchema? = nil,
        conditionValue: Double? = nil,
        formatString: String? = nil,
        numberFormatData: TableCustomFormatNumberFormatDataSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TableCustomFormatCustomFormatConditionSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableCustomFormatCustomFormatConditionSchema {
        return TableCustomFormatCustomFormatConditionSchema(
            conditionType: conditionType ?? self.conditionType,
            conditionValue: conditionValue ?? self.conditionValue,
            formatString: formatString ?? self.formatString,
            numberFormatData: numberFormatData ?? self.numberFormatData,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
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
