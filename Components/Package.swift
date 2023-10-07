// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Components",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "Components",
            targets: ["Components"]
        ),
    ],
    dependencies: [
        .package(name: "Extensions", path: "../Extensions"),
        .package(name: "API", path: "../API"),
        .package(url: "https://github.com/SDWebImage/SDWebImage.git", from: "5.18.2")
    ],
    targets: [
        .target(
            name: "Components",
            dependencies: [
                "Extensions",
                "API",
                "SDWebImage"
            ]
        ),
        .testTarget(
            name: "ComponentsTests",
            dependencies: ["Components"]
        ),
    ]
)
