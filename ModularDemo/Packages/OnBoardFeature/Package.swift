// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "OnBoardFeature",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "OnBoardFeature",
            targets: ["OnBoardFeature"]
        ),
    ],
    targets: [
        .target(
            name: "OnBoardFeature",
            dependencies: []
        ),
        .testTarget(
            name: "OnBoardFeatureTests",
            dependencies: ["OnBoardFeature"]
        ),
    ]
)

