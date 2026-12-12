import Foundation

/// An object with only the properties of ChartAxisCommon.
///
/// Every set of shared properties has one, to stand in for an object whose kind isn't
/// recognized. Nothing in the format has the type `ChartAxisCommon`, though, so this object
/// never appears in a document; its properties appear only as part of the types that adopt
/// `ChartAxisCommon`.
///
/// For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/GenericChartAxisCommon
/// for full documentation.
// MARK: - GenericChartAxisCommonSchema
public struct GenericChartAxisCommonSchema: Codable, Hashable, Equatable, Sendable {
    /// The text style of the axis labels, such as their font, size, and alignment.
    @Indirect public var labelTextStyle: ParagraphPropertiesSchema?
    /// The rotation of the axis's labels. The five straight-axis orientations correspond to
    /// rotations of 0, 45, 90, 270, and 315 degrees, `custom` carries any other rotation, and
    /// `parallel` and `perpendicular` apply to radar charts.
    public var labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?
    /// The identifier of the preset that this value adopts.
    ///
    /// A property that's absent here uses that preset, then its parent chain, and a property
    /// that's present here takes precedence. An identifier that matches no preset isn't an
    /// error: the properties it might supply fall back to their declared defaults. Declare
    /// presets in `presets.json`; a few types look first in the document's stylesheet, and their
    /// descriptions explain this.
    public var presetIdentifier: String?
    /// Whether the axis's tick labels are shown.
    public var showLabels: Bool?
    /// Whether major tick marks are shown along the axis.
    public var showMajorTickmarks: Bool?
    /// Whether minor tick marks are shown along the axis.
    public var showMinorTickmarks: Bool?
    /// Whether the axis title is shown.
    public var showTitle: Bool?
    /// The text of the axis title. Whether the title is shown is controlled separately by
    /// `show_title`.
    public var title: String?
    /// The text style of the axis title, such as its font, size, and alignment.
    @Indirect public var titleTextStyle: ParagraphPropertiesSchema?
    public let typeIdentifier: GenericChartAxisCommonSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case labelTextStyle = "label_text_style"
        case labelsOrientation = "labels_orientation"
        case presetIdentifier = "preset_identifier"
        case showLabels = "show_labels"
        case showMajorTickmarks = "show_major_tickmarks"
        case showMinorTickmarks = "show_minor_tickmarks"
        case showTitle = "show_title"
        case title = "title"
        case titleTextStyle = "title_text_style"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(labelTextStyle: ParagraphPropertiesSchema?, labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?, presetIdentifier: String?, showLabels: Bool?, showMajorTickmarks: Bool?, showMinorTickmarks: Bool?, showTitle: Bool?, title: String?, titleTextStyle: ParagraphPropertiesSchema?, typeIdentifier: GenericChartAxisCommonSchemaTypeIdentifier?, version: String?) {
        self.labelTextStyle = labelTextStyle
        self.labelsOrientation = labelsOrientation
        self.presetIdentifier = presetIdentifier
        self.showLabels = showLabels
        self.showMajorTickmarks = showMajorTickmarks
        self.showMinorTickmarks = showMinorTickmarks
        self.showTitle = showTitle
        self.title = title
        self.titleTextStyle = titleTextStyle
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: GenericChartAxisCommonSchema convenience initializers and mutators

public extension GenericChartAxisCommonSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(GenericChartAxisCommonSchema.self, from: data)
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
        labelTextStyle: ParagraphPropertiesSchema?? = nil,
        labelsOrientation: ChartAxisCommonAxisLabelOrientationSchema?? = nil,
        presetIdentifier: String?? = nil,
        showLabels: Bool?? = nil,
        showMajorTickmarks: Bool?? = nil,
        showMinorTickmarks: Bool?? = nil,
        showTitle: Bool?? = nil,
        title: String?? = nil,
        titleTextStyle: ParagraphPropertiesSchema?? = nil,
        typeIdentifier: GenericChartAxisCommonSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> GenericChartAxisCommonSchema {
        return GenericChartAxisCommonSchema(
            labelTextStyle: labelTextStyle ?? self.labelTextStyle,
            labelsOrientation: labelsOrientation ?? self.labelsOrientation,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            showLabels: showLabels ?? self.showLabels,
            showMajorTickmarks: showMajorTickmarks ?? self.showMajorTickmarks,
            showMinorTickmarks: showMinorTickmarks ?? self.showMinorTickmarks,
            showTitle: showTitle ?? self.showTitle,
            title: title ?? self.title,
            titleTextStyle: titleTextStyle ?? self.titleTextStyle,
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
