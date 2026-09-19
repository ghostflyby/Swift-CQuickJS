// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "Swift-CQuickJS",
    platforms: [
        .macOS(.v11),
        .iOS(.v13),
        .tvOS(.v13),
        .watchOS(.v6),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "CQuickJSStatic", targets: ["CQuickJSStatic"]),
        .library(name: "CQuickJSDynamic", targets: ["CQuickJSDynamic"]),
        .library(name: "CQuickJSSystem", targets: ["CQuickJSSystem"]),
    ],
    targets: [
        .binaryTarget(
            name: "CQuickJSStatic",
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.17.0-pack.1/cquickjs-static.xcframework.zip",
            checksum: "2a4f581d5c7a488b6333b8e4924881914b1dff633b973d263d2c31d2e7af9f78"
        ),
        .binaryTarget(
            name: "CQuickJSDynamic",
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.17.0-pack.1/cquickjs-dynamic.xcframework.zip",
            checksum: "ed181b04731ed13d48412fa934848edfbafa5f2333d0402ca9a976e7c6c49a00"
        ),
        .systemLibrary(
            name: "CQuickJSSystem",
            path: "Sources/CQuickJSSystem",
            pkgConfig: "quickjs-ng",
            providers: [
                .brew(["quickjs-ng"]),
            ]
        )
    ]
)
