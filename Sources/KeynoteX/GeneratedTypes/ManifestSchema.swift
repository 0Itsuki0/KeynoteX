import Foundation

/// An object that declares which version of Keynote Interchange Format a .keyx file uses.
///
/// This version information is stored in `manifest.json`. For more information, see
/// https://developer.apple.com/documentation/KeynoteInterchangeFormat/Manifest for full
/// documentation.
// MARK: - ManifestSchema
public struct ManifestSchema: Codable, Hashable, Equatable, Sendable {
    /// The package format version, in major.minor format. Keynote also reads it as a number or
    /// as a `{major, minor}` object.
    public var packageVersion: String?

    public enum CodingKeys: String, CodingKey {
        case packageVersion = "package_version"
    }

    public init(packageVersion: String?) {
        self.packageVersion = packageVersion
    }
}

// MARK: ManifestSchema convenience initializers and mutators

public extension ManifestSchema {
    init(data: Data) throws {
        self = try newJSONDecoder().decode(ManifestSchema.self, from: data)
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
        packageVersion: String?? = nil
    ) -> ManifestSchema {
        return ManifestSchema(
            packageVersion: packageVersion ?? self.packageVersion
        )
    }

    func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    func jsonString(encoding: String.Encoding = .utf8) throws -> String? {
        return String(data: try self.jsonData(), encoding: encoding)
    }
}
