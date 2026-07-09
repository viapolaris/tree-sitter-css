// swift-tools-version:5.3

import Foundation
import PackageDescription

// spm-scanner-fix: the relative-path fileExists check is false when this
// package is built as a dependency (manifest CWD is not the package root),
// silently dropping the external scanner. This grammar has one; list it.
let sources = ["src/parser.c", "src/scanner.c"]

let package = Package(
    name: "TreeSitterCSS",
    products: [
        .library(name: "TreeSitterCSS", targets: ["TreeSitterCSS"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterCSS",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterCSSTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterCSS",
            ],
            path: "bindings/swift/TreeSitterCSSTests"
        )
    ],
    cLanguageStandard: .c11
)
