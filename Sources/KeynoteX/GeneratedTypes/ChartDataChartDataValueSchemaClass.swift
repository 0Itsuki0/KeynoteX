import Foundation

/// A cell holding a date.
///
/// A cell holding a length of time.
///
/// A cell holding a number.
// MARK: - ChartDataChartDataValueSchemaClass
public struct ChartDataChartDataValueSchemaClass: Codable, Hashable, Equatable, Sendable {
    @Indirect public var date: TableDateSchema?
    /// The identifier of the preset that this value adopts. A property that's absent here uses
    /// that preset, then its parent chain, and a property that's present here takes precedence.
    /// An identifier that matches no preset isn't an error: the properties it might supply fall
    /// back to their declared defaults. Declare presets in `presets.json`; a few types look
    /// first in the document's stylesheet, and their descriptions explain this.
    public var presetIdentifier: String?
    public let typeIdentifier: ChartDataChartDataValueSchemaTypeIdentifier?
    /// The version of this object, in major.minor format. An object without one uses the latest
    /// version of its type, so you can leave it out.
    public var version: String?
    @Indirect public var duration: DurationSchema?
    public var number: Double?

    public enum CodingKeys: String, CodingKey {
        case date = "date"
        case presetIdentifier = "preset_identifier"
        case typeIdentifier = "type_identifier"
        case version = "version"
        case duration = "duration"
        case number = "number"
    }

    public init(date: TableDateSchema?, presetIdentifier: String?, typeIdentifier: ChartDataChartDataValueSchemaTypeIdentifier?, version: String?, duration: DurationSchema?, number: Double?) {
        self.date = date
        self.presetIdentifier = presetIdentifier
        self.typeIdentifier = typeIdentifier
        self.version = version
        self.duration = duration
        self.number = number
    }
}

// MARK: ChartDataChartDataValueSchemaClass convenience initializers and mutators

public extension ChartDataChartDataValueSchemaClass {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ChartDataChartDataValueSchemaClass.self, from: data)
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
        typeIdentifier: ChartDataChartDataValueSchemaTypeIdentifier?? = nil,
        version: String?? = nil,
        duration: DurationSchema?? = nil,
        number: Double?? = nil
    ) -> ChartDataChartDataValueSchemaClass {
        return ChartDataChartDataValueSchemaClass(
            date: date ?? self.date,
            presetIdentifier: presetIdentifier ?? self.presetIdentifier,
            typeIdentifier: typeIdentifier ?? self.typeIdentifier,
            version: version ?? self.version,
            duration: duration ?? self.duration,
            number: number ?? self.number
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
