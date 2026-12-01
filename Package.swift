// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "initialization",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Initialization", targets: ["Initialization"]),

        .library(name: "Initialization Foundation Integration", targets: ["Initialization Foundation Integration"]),
        .library(name: "Initialization Test Support", targets: ["Initialization Test Support"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Initialization",
            dependencies: [],
            path: "Sources/Initialization"
        ),

        .target(
            name: "Initialization Foundation Integration",
            dependencies: [
                .target(name: "Initialization")
            ],
            path: "Sources/Initialization Foundation Integration"
        ),
        .target(
            name: "Initialization Test Support",
            dependencies: [
                .target(name: "Initialization")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Initialization Tests",
            dependencies: [
                .target(name: "Initialization"),
                .target(name: "Initialization Test Support"),
            ],
            path: "Tests/Initialization Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
