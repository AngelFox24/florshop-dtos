// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import CompilerPluginSupport
import PackageDescription

let androidInteropEnabled = Context.environment["FLORSHOP_ANDROID_INTEROP"] == "1"

let swiftJavaPackages: [Package.Dependency] = androidInteropEnabled
    ? [
        .package(
            url: "https://github.com/swiftlang/swift-java",
            exact: "0.7.0"
        )
    ]
    : []

let swiftJavaTargetDependencies: [Target.Dependency] = androidInteropEnabled
    ? [
        .product(
            name: "SwiftJava",
            package: "swift-java"
        )
    ]
    : []

let swiftJavaPlugins: [Target.PluginUsage] = androidInteropEnabled
    ? [
        .plugin(
            name: "JExtractSwiftPlugin",
            package: "swift-java"
        )
    ]
    : []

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
    dependencies: swiftJavaPackages,
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "FlorShopDTOs",
            dependencies: swiftJavaTargetDependencies,
            plugins: swiftJavaPlugins
        ),
        .testTarget(
            name: "FlorShopDTOsTests",
            dependencies: ["FlorShopDTOs"]
        ),
    ]
)
