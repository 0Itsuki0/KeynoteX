import Foundation

/// Every Nth category label is shown, where N is the given value. An N of `0` is written as
/// `auto_fit` instead, and an N of `1` as `show_all`.
// MARK: - ChartCategoryAxisLabelSpacingSchemaClass
public struct ChartCategoryAxisLabelSpacingSchemaClass: Codable, Hashable, Equatable, Sendable {
    public var custom: Int
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public var typeIdentifier: ChartCategoryAxisLabelSpacingSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?

    public enum CodingKeys: String, CodingKey {
        case custom = "custom"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
    }

    public init(custom: Int, presetIdentifier: String?, typeIdentifier: ChartCategoryAxisLabelSpacingSchemaTypeIdentifier?, version: String?) {
        self.custom = custom
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
    }
}

// MARK: ChartCategoryAxisLabelSpacingSchemaClass convenience initializers and mutators

public extension ChartCategoryAxisLabelSpacingSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartCategoryAxisLabelSpacingSchemaClass.self, from: data)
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
        custom: Int? = nil,
        presetIdentifier: String?? = nil,
        typeIdentifier: ChartCategoryAxisLabelSpacingSchemaTypeIdentifier?? = nil,
        version: String?? = nil
    ) -> ChartCategoryAxisLabelSpacingSchemaClass {
        return ChartCategoryAxisLabelSpacingSchemaClass(
            custom: custom ?? self.custom,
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
