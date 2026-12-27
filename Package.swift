// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "Spacious",
    platforms: [.macOS(.v15)],
    targets: [
        .executableTarget(
            name: "Spacious",
            path: "Sources/Spacious"
        )
    ],
    swiftLanguageModes: [.v5]
)
