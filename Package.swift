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
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.15.1-pack.1/cquickjs-static.xcframework.zip",
            checksum: "e476fe2fe57ef58ad19f1c60312d21c5225a1cd986294721a6e7e34ab1f5e04a"
        ),
        .binaryTarget(
            name: "CQuickJSDynamic",
            url: "https://github.com/ghostflyby/Swift-CQuickJS/releases/download/0.15.1-pack.1/cquickjs-dynamic.xcframework.zip",
            checksum: "7e1a578179ae0d5c5749b3bd0e553cd3206eee2d126df54b7c72b16e29decc7e"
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
