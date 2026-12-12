// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "KeynoteX",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "KeynoteX",
            targets: ["KeynoteX"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "KeynoteX",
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
            path: "Examples"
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
