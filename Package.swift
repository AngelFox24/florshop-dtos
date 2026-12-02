// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "florshop-dtos",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "FlorShopDTOs",
            type: .dynamic,
            targets: ["FlorShopDTOs"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/swiftlang/swift-java",
            exact: "0.7.0"
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "FlorShopDTOs",
            dependencies: [
                .product(
                    name: "SwiftJava",
                    package: "swift-java"
                ),
            ],
            plugins: [
                .plugin(
                    name: "JExtractSwiftPlugin",
                    package: "swift-java"
                ),
            ]
        ),
        .testTarget(
            name: "FlorShopDTOsTests",
            dependencies: ["FlorShopDTOs"]
        ),
    ]
)
