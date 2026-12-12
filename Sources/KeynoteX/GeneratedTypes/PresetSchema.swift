import Foundation

/// A reusable, named set of properties that other objects inherit.
///
/// This set is stored in `presets.json`. For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Preset for full
/// documentation.
// MARK: - PresetSchema
public struct PresetSchema: Codable, Hashable, Equatable, Sendable {
    /// The name of the preset as shown in Keynote.
    public var displayName: String?
    /// The unique identifier used to refer to the preset.
    public var identifier: String
    /// The identifier of a preset that this one inherits from. If no preset has that identifier,
    /// a warning is reported and the parent is treated as empty.
    public var parentIdentifier: String?
    /// The properties that objects adopting this preset inherit.
    public var properties: [String: JSONValue]

    public enum CodingKeys: String, CodingKey {
        case displayName = "display_name"
        case identifier = "identifier"
        case parentIdentifier = "parent_identifier"
        case properties = "properties"
    }

    public init(displayName: String?, identifier: String, parentIdentifier: String?, properties: [String: JSONValue]) {
        self.displayName = displayName
        self.identifier = identifier
        self.parentIdentifier = parentIdentifier
        self.properties = properties
    }
}

// MARK: PresetSchema convenience initializers and mutators

public extension PresetSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(PresetSchema.self, from: data)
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
        displayName: String?? = nil,
        identifier: String? = nil,
        parentIdentifier: String?? = nil,
        properties: [String: JSONValue]? = nil
    ) -> PresetSchema {
        return PresetSchema(
            displayName: displayName ?? self.displayName,
            identifier: identifier ?? self.identifier,
            parentIdentifier: parentIdentifier ?? self.parentIdentifier,
            properties: properties ?? self.properties
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
