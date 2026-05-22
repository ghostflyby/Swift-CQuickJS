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
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.15.0-pack.1/cquickjs-static.xcframework.zip",
            checksum: "f4e9526914178208067cd93a7cdd1ea0519048a1018709d575ef139d3000a851"
        ),
        .binaryTarget(
            name: "CQuickJSDynamic",
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.15.0-pack.1/cquickjs-dynamic.xcframework.zip",
            checksum: "e7573e0cb884230cad887121779d5b48b6aca1ade5b47f17b065320b056f7ea9"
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
