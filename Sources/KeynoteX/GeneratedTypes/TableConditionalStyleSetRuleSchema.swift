import Foundation

/// A single conditional highlighting rule with a predicate and styling to apply when the
/// predicate is true.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Table.ConditionalStyleSet.Rule
/// for full documentation.
// MARK: - TableConditionalStyleSetRuleSchema
public struct TableConditionalStyleSetRuleSchema: Codable, Hashable, Equatable, Sendable {
    /// The cell styling to apply when the predicate is true.
    @Indirect public var cellStyle: TableCellPropertiesSchema?
    /// The condition that determines when this rule applies.
    @Indirect public var predicate: TablePredicateSchema
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    /// The built-in conditional-highlighting preset this rule represents. A named preset
    /// supplies the styling when `cell_style` and `text_style` are omitted; when either is
    /// present, it overrides the preset. `custom`, or no value at all, makes the rule fully
    /// custom.
    public var presetKind: TableConditionalStyleSetRulePresetKindSchema?
    /// The text styling to apply when the predicate is true.
    @Indirect public var textStyle: ParagraphPropertiesSchema?
    public let typeIdentifier: TableConditionalStyleSetRuleSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case cellStyle = "cell_style"
        case predicate = "predicate"
        case presetIdentifier = "preset_identifier"
        case presetKind = "preset_kind"
        case textStyle = "text_style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(cellStyle: TableCellPropertiesSchema?, predicate: TablePredicateSchema, presetIdentifier: String?, presetKind: TableConditionalStyleSetRulePresetKindSchema?, textStyle: ParagraphPropertiesSchema?, typeIdentifier: TableConditionalStyleSetRuleSchemaTypeIdentifier?, version: String?) {
        self.cellStyle = cellStyle
        self.predicate = predicate
        self.presetIdentifier = presetIdentifier
        self.presetKind = presetKind
        self.textStyle = textStyle
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: TableConditionalStyleSetRuleSchema convenience initializers and mutators

public extension TableConditionalStyleSetRuleSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(TableConditionalStyleSetRuleSchema.self, from: data)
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
        cellStyle: TableCellPropertiesSchema?? = nil,
        predicate: TablePredicateSchema? = nil,
        presetIdentifier: String?? = nil,
        presetKind: TableConditionalStyleSetRulePresetKindSchema?? = nil,
        textStyle: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: TableConditionalStyleSetRuleSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> TableConditionalStyleSetRuleSchema {
        return TableConditionalStyleSetRuleSchema(
            cellStyle: cellStyle ?? self.cellStyle,
            predicate: predicate ?? self.predicate,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            presetKind: presetKind ?? self.presetKind,
            textStyle: textStyle ?? self.textStyle,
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
