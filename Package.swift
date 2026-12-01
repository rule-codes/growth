// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "growth",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Growth", targets: ["Growth"]),

        .library(name: "Growth Foundation Integration", targets: ["Growth Foundation Integration"]),
        .library(name: "Growth Test Support", targets: ["Growth Test Support"]),
    ],
    traits: [
        .trait(name: "Memory", description: "Memory integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/memory", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ratio",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(
            name: "Absorbed swift-growth-memory Tests",
            dependencies: [
                .target(name: "Growth", condition: .when(traits: ["Memory"]))
            ],
            path: "Tests/Absorbed swift-growth-memory Tests"
        ),
        .target(
            name: "Growth",
            dependencies: [
                .product(name: "Memory", package: "memory", condition: .when(traits: ["Memory"])),
                .product(name: "Ratio", package: "ratio"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Growth"
        ),

        .target(
            name: "Growth Foundation Integration",
            dependencies: [
                .target(name: "Growth")
            ],
            path: "Sources/Growth Foundation Integration"
        ),
        .target(
            name: "Growth Test Support",
            dependencies: [
                .target(name: "Growth")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Growth Tests",
            dependencies: [
                .product(name: "Ratio", package: "ratio"),
                .target(name: "Growth"),
                .target(name: "Growth Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Growth Tests"
        ),
        .testTarget(
            name: "Growth Checked Factor Migration Tests",
            dependencies: [
                .target(name: "Growth"),
                .product(name: "Ratio", package: "ratio"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Tests/Growth Checked Factor Migration Tests"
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
