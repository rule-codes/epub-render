// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "epub-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "EPUB Render", targets: ["EPUB Render"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/epub", branch: "main"),
        .package(url: "https://github.com/rule-codes/html", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main", traits: ["Render"]),
        .package(url: "https://github.com/rule-codes/w3c-epub", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-21320", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601", branch: "main"),
    ],
    targets: [
        .target(
            name: "EPUB Render",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "EPUB", package: "epub"),
                .product(name: "HTML", package: "html"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html"),
                .product(name: "W3C EPUB", package: "w3c-epub"),
                .product(name: "ISO 21320", package: "iso-21320"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "ISO 8601", package: "iso-8601"),
            ]
        ),
        .testTarget(
            name: "EPUB Render Tests",
            dependencies: [
                .target(name: "EPUB Render"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTML", package: "html"),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "ISO 8601", package: "iso-8601"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
