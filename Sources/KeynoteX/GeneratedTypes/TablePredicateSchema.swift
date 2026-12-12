import Foundation

/// The condition that determines when this rule applies.
///
/// A condition that's evaluated against a single cell's value.
///
/// Some predicates evaluate the cell relative to its column instead. Predicates are used by
/// conditional highlighting rules and, in future versions, by table filter rules.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate for
/// full documentation.
///
/// The predicate evaluated against the row's value in the enclosing filter's column. It can
/// use any predicate type, including filter-specific cases such as `in_list` and
/// `duplicates`.
// MARK: - TablePredicateSchema
public struct TablePredicateSchema: Codable, Hashable, Equatable, Sendable {
    /// The time unit for the first value of relative date predicates (`date_is_in_the_last`,
    /// `date_is_in_the_next`, `date_before_relative`, `date_after_relative`,
    /// `date_between_relative`, `date_in_this`). For example, a `value1` of 5 with a
    /// `date_qualifier1` of `years` means “5 years.” It's required for these predicates.
    public var dateQualifier1: TablePredicateDateQualifierSchema?
    /// The time unit for the second value of relative-date range predicates
    /// (`date_between_relative`). It's required only when both ends of the range need separate
    /// units.
    public var dateQualifier2: TablePredicateDateQualifierSchema?
    /// The display unit for the first value of duration predicates. The duration value itself is
    /// stored as a number of seconds, and this unit determines how to interpret it; for example,
    /// 3600 seconds with a `duration_unit1` of `hour` means “1 hour.” It's required for duration
    /// predicates.
    public var durationUnit1: TablePredicateDurationUnitSchema?
    /// The display unit for the second value of duration range predicates
    /// (`duration_is_between`, `duration_is_not_between`). It's required when those predicates
    /// are used.
    public var durationUnit2: TablePredicateDurationUnitSchema?
    /// The kind of comparison or test to perform. It determines which of `value1`, `value2`,
    /// `value_list`, `qualifier`, `date_qualifier1`, `date_qualifier2`, `duration_unit1`, and
    /// `duration_unit2` are required.
    public var predicateType: TablePredicatePredicateTypeSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The case sensitivity of a text predicate (`text_contains`, `text_begins_with`,
    /// `text_ends_with`, `text_is`, `text_is_not`, `text_does_not_contain`,
    /// `text_not_starts_with`, `text_not_ends_with`). If it's omitted, it defaults to
    /// `case_insensitive`.
    public var qualifier: TablePredicateQualifierSchema?
    public let typeIdentifier: TablePredicateSchemaTypeIdentifier?
    /// The value the predicate compares the cell against. Predicates that take no operand, such
    /// as `is_blank` or `date_is_today`, ignore it, and the top and bottom predicates use it as
    /// the threshold count N. Its `Value` case must match the data type `predicate_type`
    /// operates on. For example, `text_contains` expects text.
    @Indirect public var value1: TablePredicateValueSchema?
    /// The second comparison value. It's required only for range predicates (`value_between`,
    /// `value_not_between`, `date_is_between`, `duration_is_between`, `date_between_relative`,
    /// `duration_is_not_between`). It must use the same `Value` case as `value1`.
    @Indirect public var value2: TablePredicateValueSchema?
    /// The ordered list of typed values that the `in_list` and `not_in_list` predicates compare
    /// the cell against. All entries must use the same `Value` case. If it's present, `value1`
    /// and `value2` are ignored.
    public var valueList: [TablePredicateValueSchema]?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case dateQualifier1 = "date_qualifier1"
        case dateQualifier2 = "date_qualifier2"
        case durationUnit1 = "duration_unit1"
        case durationUnit2 = "duration_unit2"
        case predicateType = "predicate_type"
        case presetIdentifier = "preset_identifier"
        case qualifier = "qualifier"
        case typeIdentifier = "type_identifier"
        case value1 = "value1"
        case value2 = "value2"
        case valueList = "value_list"
        case version = "version"
    }

    public init(dateQualifier1: TablePredicateDateQualifierSchema?, dateQualifier2: TablePredicateDateQualifierSchema?, durationUnit1: TablePredicateDurationUnitSchema?, durationUnit2: TablePredicateDurationUnitSchema?, predicateType: TablePredicatePredicateTypeSchema, presetIdentifier: String?, qualifier: TablePredicateQualifierSchema?, typeIdentifier: TablePredicateSchemaTypeIdentifier?, value1: TablePredicateValueSchema?, value2: TablePredicateValueSchema?, valueList: [TablePredicateValueSchema]?, version: String?) {
        self.dateQualifier1 = dateQualifier1
        self.dateQualifier2 = dateQualifier2
        self.durationUnit1 = durationUnit1
        self.durationUnit2 = durationUnit2
        self.predicateType = predicateType
        self.presetIdentifier = presetIdentifier
        self.qualifier = qualifier
        self.typeIdentifier = typeIdentifier
        self.value1 = value1
        self.value2 = value2
        self.valueList = valueList
        self.version = version
    }
}

// MARK: TablePredicateSchema convenience initializers and mutators

public extension TablePredicateSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TablePredicateSchema.self, from: data)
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
        dateQualifier1: TablePredicateDateQualifierSchema?? = nil,
        dateQualifier2: TablePredicateDateQualifierSchema?? = nil,
        durationUnit1: TablePredicateDurationUnitSchema?? = nil,
        durationUnit2: TablePredicateDurationUnitSchema?? = nil,
        predicateType: TablePredicatePredicateTypeSchema? = nil,
        presetIdentifier: String?? = nil,
        qualifier: TablePredicateQualifierSchema?? = nil,
        typeIdentifier: TablePredicateSchemaTypeIdentifier?? = nil,
        value1: TablePredicateValueSchema?? = nil,
        value2: TablePredicateValueSchema?? = nil,
        valueList: [TablePredicateValueSchema]?? = nil,
        version: String?? = nil
    ) -> TablePredicateSchema {
        return TablePredicateSchema(
            dateQualifier1: dateQualifier1 ?? self.dateQualifier1,
            dateQualifier2: dateQualifier2 ?? self.dateQualifier2,
            durationUnit1: durationUnit1 ?? self.durationUnit1,
            durationUnit2: durationUnit2 ?? self.durationUnit2,
            predicateType: predicateType ?? self.predicateType,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            qualifier: qualifier ?? self.qualifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            value1: value1 ?? self.value1,
            value2: value2 ?? self.value2,
            valueList: valueList ?? self.valueList,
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
