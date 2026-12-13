import Foundation
import ZIPFoundation

// MARK: - KeynoteError
public enum KeynoteError: LocalizedError {
    case invalidVersion
    case duplicateIdentifier
    case presetDNE
    case invalidSourceKeyX(reason: String)

    public var errorDescription: String? {
        switch self {
        case .invalidVersion:
            "Invalid version. The version must be in `major.minor` format."
        case .duplicateIdentifier:
            "Identifiers must be unique across the whole document."
        case .presetDNE:
            "Preset for the given identifier does not exist."
        case .invalidSourceKeyX(let reason):
            "Source file is invalid: " + reason
        }
    }
}

private enum KeynoteFileName {
    static let presentationFileName = "main.json"
    static let manifestFileName = "manifest.json"
    static let presetsFileName = "presets.json"

    /// the data for each indirectly referenced resource MUST be stored as a file `directly` inside the archive’s `Data/` directory,
    /// named with the resource’s identifier. If the resource has no identifier, a reader uses its filename as the name instead.
    static let dataFolderName = "Data"
}

// MARK: - KeynoteDocument
/// `KeynoteDocument`:   representation of a .keyx document
@dynamicMemberLookup
public struct KeynoteDocument {

    /// A document's root object, which describes one Keynote presentation.
    private var presentation: PresentationSchema

    /// An array of  reusable, named set of properties that other objects inherit.
    public private(set) var presets: [PresetSchema] = []

    /// An object that declares which version of Keynote Interchange Format a .keyx file uses.
    private var manifest: ManifestSchema? = nil

    /// Media files, such as images and movies, that objects in main.json refer to by name
    /// [identifier:URL in temporary directory]
    private var data: [String: URL] = [:]

    // MARK: - initializers
    public init(
        presentation: PresentationSchema,
        presets: [PresetSchema] = [],
        manifest: ManifestSchema? = nil,
        data: [String: URL] = [:]
    ) {
        self.presentation = presentation
        self.presets = presets
        self.manifest = manifest
        self.data = data
    }

    public init(
        theme: String = "White",
        slides: Int = 1,
        width: Double = 1920,
        height: Double = 1080
    ) {
        let presentation = PresentationSchema(
            theme: theme,
            slides: slides,
            width: width,
            height: height
        )
        self.presentation = presentation
    }

    public init(url: URL) throws {
        try Self.unzip(url, to: packageDirectory)
        let presentationURL = Self.url(
            packageDirectory,
            KeynoteFileName.presentationFileName
        )
        guard Self.fileExists(at: presentationURL) else {
            throw KeynoteError.invalidSourceKeyX(
                reason: KeynoteFileName.presentationFileName + " not found."
            )
        }
        self.presentation = try PresentationSchema(fromURL: presentationURL)
        let manifestURL = Self.url(
            packageDirectory,
            KeynoteFileName.manifestFileName
        )
        if Self.fileExists(at: manifestURL) {
            self.manifest = try ManifestSchema(fromURL: manifestURL)
        }
        let presetsURL = Self.url(
            packageDirectory,
            KeynoteFileName.presetsFileName
        )
        if Self.fileExists(at: presetsURL) {
            self.presets = try [PresetSchema].init(fromURL: presetsURL)
        }
        let dataURL = Self.url(packageDirectory, KeynoteFileName.dataFolderName)
        if Self.fileExists(at: dataURL) {
            let files = try Self.files(in: dataURL)
            self.data = Dictionary(
                uniqueKeysWithValues: files.map { ($0.lastPathComponent, $0) }
            )
        }
    }

    // MARK: - helper properties
    /// Keynote Interchange Format structure
    /// ```
    /// .
    /// └── Data/
    /// │   ├── resource1.png
    /// │   ├── ...
    /// │   └── resourceN.xxx
    /// ├── main.json
    /// ├── manifest.json
    /// └── presets.json
    /// ```
    private static let baseDirectory = URL.temporaryDirectory.appending(
        path: "KeynoteXArchive"
    )

    /// One per document. The directory to build unzipped keynote structure.
    private let packageDirectory: URL = baseDirectory.appending(
        path: UUID().uuidString
    )

    private let fileManager = FileManager.default
}

// MARK: - Presets
extension KeynoteDocument {
    public mutating func addPreset(_ preset: PresetSchema) throws {
        try checkPresetDuplication(preset)
        self.presets.append(preset)
    }

    /// Remove all presets with the given identifier as well as presets that inherit from the removed preset
    public mutating func removePreset(_ identifier: String) {
        self.presets.removeAll {
            $0.identifier == identifier || $0.parentIdentifier == identifier
        }
    }

    public mutating func updatePreset(
        _ identifier: String,
        parentIdentifier: String?,
        properties: [String: JSONValue]
    ) throws {
        guard
            let index = self.presets.firstIndex(where: {
                $0.identifier == identifier
            })
        else {
            throw KeynoteError.presetDNE
        }
        self.presets[index].parentIdentifier = parentIdentifier
        self.presets[index].properties = properties
    }

    private func checkPresetDuplication(_ preset: PresetSchema) throws {
        if self.presets.contains(where: { $0.identifier == preset.identifier })
        {
            throw KeynoteError.duplicateIdentifier
        }
    }
}

// MARK: - Manifest (package version)
extension KeynoteDocument {
    /// The package format version, in `major.minor` format.
    public var packageVersion: String? {
        self.manifest?.packageVersion
    }

    /// `version`: The package format version, in `major.minor` format
    public mutating func setPackageVersion(_ version: String?)
        throws(KeynoteError)
    {
        guard let version else {
            self.manifest = nil
            return
        }

        guard isValidVersion(version) else {
            throw KeynoteError.invalidVersion
        }

        self.manifest = ManifestSchema(packageVersion: version)
    }

    private func isValidVersion(_ version: String) -> Bool {
        // Matches one or more digits, a literal dot, and one or more digits
        let regex = /^\d+\.\d+$/
        return version.wholeMatch(of: regex) != nil
    }
}

// MARK: - Indirect resources
extension KeynoteDocument {
    /// an array of indirect resource identifiers added.
    public var resourceIdentifiers: [String] {
        self.data.map(\.key)
    }

    /// Add an indirect resource to be used within the keynote presentation to the the `Data` folder.
    ///
    /// `identifier`:
    /// - if not specified explicitly when creating indirect resource (`ResourceIndirectResourceSchema`), it is default to be the same as filename. Pass in the `filename` as `identifier` here.
    public mutating func addResource(data: Data, identifier: String) throws {
        try checkDataDuplication(for: identifier)
        let dataFolder = try dataFolder()
        let url = Self.url(dataFolder, identifier)
        try? fileManager.removeItem(at: url)
        try data.write(to: url)
        self.data[identifier] = url
    }

    /// Add an indirect resource to be used within the keynote presentation to the the `Data` folder.
    ///
    /// `identifier`:
    /// - if not specified explicitly when creating indirect resource (`ResourceIndirectResourceSchema`), it is default to be the same as filename.
    public mutating func addResource(file: URL, identifier: String?) throws {
        let identifier = identifier ?? file.lastPathComponent
        try checkDataDuplication(for: identifier)
        let dataFolder = try dataFolder()
        let url = Self.url(dataFolder, identifier)
        try? fileManager.removeItem(at: url)
        let _ = file.startAccessingSecurityScopedResource()
        defer {
            file.stopAccessingSecurityScopedResource()
        }
        try fileManager.copyItem(at: file, to: url)
        self.data[identifier] = url
    }

    /// Update an added resource.
    ///
    /// `identifier`:
    /// - if not specified explicitly when adding the resource, it will be the filename.
    public mutating func updateResource(_ identifier: String, with data: Data)
        throws
    {
        self.removeResource(identifier)
        try self.addResource(data: data, identifier: identifier)
    }

    /// Update an added resource.
    ///
    /// `identifier`:
    /// - if not specified explicitly when adding the resource, it will be the filename.
    public mutating func updateResource(_ identifier: String, with file: URL)
        throws
    {
        self.removeResource(identifier)
        try self.addResource(file: file, identifier: identifier)
    }

    /// Remove an added indirect resource from the `Data` folder.
    ///
    /// `identifier`:
    /// - if not specified explicitly when adding the resource, it will be the filename.
    public mutating func removeResource(_ identifier: String) {
        guard let url = self.data[identifier] else { return }
        try? fileManager.removeItem(at: url)
        self.data.removeValue(forKey: identifier)
    }

    /// Remove all added indirect resource from the `Data` folder.
    public mutating func removeAllResources() {
        for (_, url) in self.data {
            try? fileManager.removeItem(at: url)
        }
        self.data = [:]
    }

    private func dataFolder() throws -> URL {
        let dataFolder = Self.url(
            packageDirectory,
            KeynoteFileName.dataFolderName
        )
        try Self.createDirectory(dataFolder)
        return dataFolder
    }

    private func checkDataDuplication(for identifier: String) throws {
        if self.data.keys.contains(identifier) {
            throw KeynoteError.duplicateIdentifier
        }
    }
}

// MARK: - Create .keyx archive
extension KeynoteDocument {
    /// Save a `KeynoteDocument` as Keynote
    public func save(to url: URL) throws {
        let keynotePackage = try self.createKeynotePackage()
        try Self.zip(keynotePackage, to: url)
    }

    /// Note:
    /// - No need to build `Data` folder here as it is already built when adding the resources.
    private func createKeynotePackage() throws -> URL {
        try Self.createDirectory(packageDirectory)

        let presentation = try self.presentation.jsonData()
        try presentation.write(
            to: Self.url(packageDirectory, KeynoteFileName.presentationFileName)
        )

        if let manifest = try self.manifest?.jsonData() {
            try manifest.write(
                to: Self.url(packageDirectory, KeynoteFileName.manifestFileName)
            )
        }

        let presets = try self.presets.jsonData()
        try presets.write(
            to: Self.url(packageDirectory, KeynoteFileName.presetsFileName)
        )

        return packageDirectory
    }

}

// MARK: - static implementations
extension KeynoteDocument {

    private static func url(_ base: URL, _ path: String) -> URL {
        return base.appending(path: path)
    }

    private static func createDirectory(_ url: URL) throws {
        guard !FileManager.default.fileExists(atPath: url.path()) else {
            return
        }
        try FileManager.default.createDirectory(
            at: url,
            withIntermediateDirectories: true,
            attributes: nil
        )
    }

    private static func fileExists(at url: URL) -> Bool {
        FileManager.default.fileExists(atPath: url.path())
    }

    private static func files(in directory: URL) throws -> [URL] {
        let fileManager = FileManager.default
        let resourceKeys: [URLResourceKey] = [.isRegularFileKey]
        let items = try fileManager.contentsOfDirectory(
            at: directory,
            includingPropertiesForKeys: resourceKeys,
            options: [.skipsHiddenFiles]
        )
        return items.filter { url in
            let resourceValues = try? url.resourceValues(
                forKeys: Set(resourceKeys)
            )
            return resourceValues?.isRegularFile == true
        }
    }

    private static func zip(_ source: URL, to destination: URL) throws {
        let _ = source.startAccessingSecurityScopedResource()
        let _ = destination.startAccessingSecurityScopedResource()
        defer {
            source.stopAccessingSecurityScopedResource()
            destination.stopAccessingSecurityScopedResource()
        }
        try FileManager.default.zipItem(at: source, to: destination)
    }

    private static func unzip(_ source: URL, to destination: URL) throws {
        let _ = source.startAccessingSecurityScopedResource()
        let _ = destination.startAccessingSecurityScopedResource()
        defer {
            source.stopAccessingSecurityScopedResource()
            destination.stopAccessingSecurityScopedResource()
        }

        try FileManager.default.createDirectory(
            at: destination,
            withIntermediateDirectories: true,
            attributes: nil
        )

        try FileManager.default.unzipItem(at: source, to: destination)
    }
}

// MARK: - dynamic member lookup
extension KeynoteDocument {
    public subscript<T>(
        dynamicMember keyPath: WritableKeyPath<PresentationSchema, T>
    ) -> T {
        get { return self.presentation[keyPath: keyPath] }
        set { self.presentation[keyPath: keyPath] = newValue }
    }
}

// MARK: - SwiftUI Document Conformance
//import SwiftUI
//extension KeynoteDocument: Document {
//    
//}

//
//import SwiftUI
//import UniformTypeIdentifiers
//
//nonisolated extension UTType {
//    static var lens: UTType {
//        UTType(exportedAs: "itsuki.enjoy.DevLens.LensDoc", conformingTo: .data)
//    }
//}
//
//nonisolated extension LensDocument: Codable {
//    enum CodingKeys: CodingKey {
//        case imageData
//        case shapes
//        case rulers
//        case texts
//        case objectDisplayOrder
//        case indicatorColor
//    }
//
//    init(from decoder: any Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//        self.imageData = try container.decode(Data.self, forKey: .imageData)
//
//        self.shapes =
//        (try? container.decode([ShapeConfig].self, forKey: .shapes)) ?? []
//        self.rulers =
//        (try? container.decode([RulerConfig].self, forKey: .rulers)) ?? []
//        self.texts =
//        (try? container.decode([TextConfig].self, forKey: .texts)) ?? []
//
//        var fallbackIds: [UUID] = shapes.map(\.id)
//        fallbackIds.append(contentsOf: rulers.map(\.id))
//        fallbackIds.append(contentsOf: texts.map(\.id))
//
//        self.objectDisplayOrder =
//        (try? container.decode([UUID].self, forKey: .objectDisplayOrder))
//        ?? fallbackIds
//
//        self.indicatorColor = try? container.decodeIfPresent(
//            Color.Resolved.self,
//            forKey: .indicatorColor
//        )
//    }
//}
//
//struct LensDocument: FileDocument {
//    var imageData: Data
//
//    static var readableContentTypes: [UTType] { [.lens, .png] }
//
//    var shapes: [ShapeConfig] = []
//    var rulers: [RulerConfig] = []
//    var texts: [TextConfig] = []
//    var objectDisplayOrder: [UUID] = []
//
//    var indicatorColor: Color.Resolved? = nil
//
//    init(
//        imageData: Data,
//        shapes: [ShapeConfig] = [],
//        rulers: [RulerConfig] = [],
//        texts: [TextConfig] = [],
//        objectDisplayOrder: [UUID] = [],
//        indicatorColor: Color? = nil
//    ) {
//        self.imageData = imageData
//        self.shapes = shapes
//        self.rulers = rulers
//        self.texts = texts
//        self.objectDisplayOrder = objectDisplayOrder
//        if let indicatorColor {
//            self.indicatorColor = indicatorColor.resolve(
//                in: EnvironmentValues()
//            )
//        }
//    }
//
//    init(url: URL) throws {
//        let _ = url.startAccessingSecurityScopedResource()
//        let data = try Data(contentsOf: url)
//        if url.isLens {
//            let decodedDocument = try JSONDecoder().decode(
//                LensDocument.self,
//                from: data
//            )
//            self = decodedDocument
//        } else {
//            self.imageData = data
//        }
//    }
//
//    init(configuration: ReadConfiguration) throws {
//        guard let data = configuration.file.regularFileContents else {
//            throw CocoaError(.fileReadCorruptFile)
//        }
//
//        if configuration.contentType == .image {
//            self.imageData = data
//        } else {
//            let decodedDocument = try JSONDecoder().decode(
//                LensDocument.self,
//                from: data
//            )
//            self = decodedDocument
//        }
//    }
//
//    func save(to url: URL) throws {
//        let _ = url.startAccessingSecurityScopedResource()
//        if UTType(filenameExtension: url.pathExtension) == .lens {
//            let encoder = JSONEncoder()
//            encoder.dateEncodingStrategy = .iso8601
//            let data = try encoder.encode(self)
//            try data.write(to: url)
//        } else {
//            try imageData.write(to: url)
//        }
//    }
//
//    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
//        if configuration.contentType == .lens {
//            let encoder = JSONEncoder()
//            encoder.dateEncodingStrategy = .iso8601
//            let data = try encoder.encode(self)
//            return FileWrapper(regularFileWithContents: data)
//        } else {
//            return FileWrapper(regularFileWithContents: imageData)
//        }
//    }
//}


// TODO: - consider adding validation before saving?
/// https://developer.apple.com/documentation/keynoteinterchangeformat/understanding-authoring-requirements-for-keynote-interchange-format
/// func validate() {}



