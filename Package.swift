// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "quantity",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Quantity", targets: ["Quantity"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/tagged", branch: "main")
    ],
    targets: [
        .target(
            name: "Quantity",
            dependencies: [
                .product(name: "Tagged", package: "tagged")
            ]
        ),
        .testTarget(
            name: "Quantity Tests",
            dependencies: [
                .target(name: "Quantity")
            ]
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
