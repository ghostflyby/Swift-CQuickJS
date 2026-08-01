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
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.16.0-pack.1/cquickjs-static.xcframework.zip",
            checksum: "eb5ac28b7e0d5a2759132395bd1f81c2fe346d9b598ef81348d88a930b747c73"
        ),
        .binaryTarget(
            name: "CQuickJSDynamic",
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.16.0-pack.1/cquickjs-dynamic.xcframework.zip",
            checksum: "a6966953cc36850b2d7ddf84e79f207a565d494f9b3e677dd11fbda7fa606296"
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
