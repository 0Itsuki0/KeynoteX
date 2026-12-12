import Foundation

/// The value the predicate compares the cell against. Predicates that take no operand, such
/// as `is_blank` or `date_is_today`, ignore it, and the top and bottom predicates use it as
/// the threshold count N. Its `Value` case must match the data type `predicate_type`
/// operates on. For example, `text_contains` expects text.
///
/// A typed comparison value.
///
/// This value is carried in `Table.Predicate.value1` or `Table.Predicate.value2`.
///
/// Its case must match the data type the predicate operates on.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.Predicate.Value
/// for full documentation.
///
/// The second comparison value. It's required only for range predicates (`value_between`,
/// `value_not_between`, `date_is_between`, `duration_is_between`, `date_between_relative`,
/// `duration_is_not_between`). It must use the same `Value` case as `value1`.
///
/// Absolute date value, used by absolute date predicates.
///
/// Examples of these values are `date_is_before`, `date_is_after`, `date_is_between`,
/// `date_is_exactly`, and `date_is_the_date`.
///
/// Duration value in seconds, used by duration predicates. The accompanying
/// `Table.Predicate.duration_unit1` (or `duration_unit2`) determines how to interpret the
/// value.
///
/// Numeric value, used by value-comparison predicates, for example, `value_equal`,
/// `value_greater_than`, and `value_between`, and by relative date predicates that take a
/// unit count, for example, `date_is_in_the_last`.
///
/// The comparison operand is another cell rather than a literal value (for example, “date is
/// before [B2]”). A reader compares the referenced cell's value at evaluation time. A
/// version 1.0 reader doesn't support a cell operand: a rule that compares against a
/// `reference` in `value1` or `value2` is dropped and a warning is reported, and a
/// `reference` entry in `value_list` is skipped.
///
/// Text value, used by text-matching predicates (such as `text_contains`,
/// `text_begins_with`, `text_ends_with`, and `text_is`).
// MARK: - TablePredicateValueSchema
public struct TablePredicateValueSchema: Codable, Hashable, Equatable, Sendable {
    @Indirect public var date: TableDateSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: TablePredicateValueSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    public var duration: Double?
    public var number: Double?
    @Indirect public var reference: TablePredicateReferenceSchema?
    public var text: String?

    public enum CodingKeys: String, CodingKey {
        case date = "date"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case duration = "duration"
        case number = "number"
        case reference = "reference"
        case text = "text"
    }

    public init(date: TableDateSchema?, presetIdentifier: String?, typeIdentifier: TablePredicateValueSchemaTypeIdentifier?, version: String?, duration: Double?, number: Double?, reference: TablePredicateReferenceSchema?, text: String?) {
        self.date = date
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.duration = duration
        self.number = number
        self.reference = reference
        self.text = text
    }
}

// MARK: TablePredicateValueSchema convenience initializers and mutators

public extension TablePredicateValueSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TablePredicateValueSchema.self, from: data)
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
        date: TableDateSchema?? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: TablePredicateValueSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        duration: Double?? = nil,
        number: Double?? = nil,
        reference: TablePredicateReferenceSchema?? = nil,
        text: String?? = nil
    ) -> TablePredicateValueSchema {
        return TablePredicateValueSchema(
            date: date ?? self.date,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            duration: duration ?? self.duration,
            number: number ?? self.number,
            reference: reference ?? self.reference,
            text: text ?? self.text
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
