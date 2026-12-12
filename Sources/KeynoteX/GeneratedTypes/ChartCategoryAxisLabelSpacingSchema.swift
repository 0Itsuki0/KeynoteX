import Foundation

/// The spacing of the category labels. `auto_fit` lets the chart pick the spacing,
/// `show_all` shows a label for every category, and `custom` shows every Nth label. `none`
/// is never written.
///
/// The spacing of the category labels along the axis.
///
/// A label can be shown for every category, or for a reduced set chosen to fit the space
/// available.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/ChartCategoryAxis.LabelSpacing
/// for full documentation.
public enum ChartCategoryAxisLabelSpacingSchema: Codable, Hashable, Equatable, Sendable {
    case chartCategoryAxisLabelSpacingSchemaClass(ChartCategoryAxisLabelSpacingSchemaClass)
    case enumeration(ChartCategoryAxisLabelSpacingSchemaEnum)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let x = try? container.decode(ChartCategoryAxisLabelSpacingSchemaEnum.self) {
            self = .enumeration(x)
            return
        }
        if let x = try? container.decode(ChartCategoryAxisLabelSpacingSchemaClass.self) {
            self = .chartCategoryAxisLabelSpacingSchemaClass(x)
            return
        }
        throw DecodingError.typeMismatch(ChartCategoryAxisLabelSpacingSchema.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for ChartCategoryAxisLabelSpacingSchema"))
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .chartCategoryAxisLabelSpacingSchemaClass(let x):
            try container.encode(x)
        case .enumeration(let x):
            try container.encode(x)
        }
    }
}
