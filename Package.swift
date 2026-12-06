// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "css-html-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [.library(name: "CSS HTML Rendering", targets: ["CSS HTML Rendering"])],
    dependencies: [
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
    ],
    targets: [
        .target(
            name: "CSS HTML Rendering",
            dependencies: [
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Animations", package: "w3c-css"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Box Model", package: "w3c-css"),
                .product(name: "W3C CSS Cascade", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Compositing", package: "w3c-css"),
                .product(name: "W3C CSS Containment", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Grid", package: "w3c-css"),
                .product(name: "W3C CSS Images", package: "w3c-css"),
                .product(name: "W3C CSS Lists", package: "w3c-css"),
                .product(name: "W3C CSS Logical", package: "w3c-css"),
                .product(name: "W3C CSS Masking", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Multicolumn", package: "w3c-css"),
                .product(name: "W3C CSS Paged", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
                .product(name: "W3C CSS Scroll", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Visual", package: "w3c-css"),
                .product(name: "W3C CSS Writing Modes", package: "w3c-css"),
            ]
        ),
        .testTarget(
            name: "CSS HTML Rendering Tests",
            dependencies: [
                .target(name: "CSS HTML Rendering"),
                .product(name: "HTML Render Test Support", package: "html-render"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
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
