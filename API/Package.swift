// swift-tools-version: 5.8
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "API",
    platforms: [.iOS(.v14)],
    products: [
        .library(
            name: "API",
            targets: ["API"]
        ),
    ],
    dependencies: [
        .package(name: "Extensions", path: "../Extensions"),
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.8.0")
    ],
    targets: [
        .target(
            name: "API",
            dependencies: [
                "Extensions",
                "Alamofire"
            ]),
        .testTarget(
            name: "APITests",
            dependencies: ["API"]
        )
    ]
)
