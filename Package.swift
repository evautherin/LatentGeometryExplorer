// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "LatentGeometryExplorer",
    platforms: [
        .iOS("27.0"),
        .macOS("27.0"),
        .visionOS("27.0")
    ],
    products: [
        .library(
            name: "LatentGeometryExplorer",
            targets: ["LatentGeometryExplorer"]
        )
    ],
    targets: [
        .target(
            name: "LatentGeometryExplorer"
        ),
        .testTarget(
            name: "LatentGeometryExplorerTests",
            dependencies: ["LatentGeometryExplorer"]
        )
    ]
)
