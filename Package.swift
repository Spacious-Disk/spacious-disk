// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Spacious",
    platforms: [.macOS(.v15)],
    targets: [
        .executableTarget(
            name: "Spacious",
            path: "src/spacious",
            exclude: ["App", "component.yml", "docs", "tests"]
        ),
        .testTarget(
            name: "SpaciousTests",
            dependencies: ["Spacious"],
            path: "src/spacious/tests"
        )
    ],
    swiftLanguageModes: [.v5]
)
