// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "KeynoteX",
    platforms: [
        .iOS("27.3"), .macOS("27.3"), .visionOS("27.3"), .watchOS("27.3"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "KeynoteX",
            targets: ["KeynoteX"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/weichsel/ZIPFoundation.git", .upToNextMinor(from: "0.9.21"))
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "KeynoteX",
            dependencies: ["ZIPFoundation"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
                .defaultIsolation(nil),   // generated types must stay nonisolated; see README "Build time issue"
            ],
        ),
        .executableTarget(
            name: "Examples",
            dependencies: [
                "KeynoteX"
            ],
            path: "Examples",
            resources: [
                .copy("Resources")
            ],
        ),
        .testTarget(
            name: "KeynoteXTests",
            dependencies: ["KeynoteX"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
