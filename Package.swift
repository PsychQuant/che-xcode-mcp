// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "CheXcodeMCP",
    platforms: [
        .macOS(.v15)
    ],
    dependencies: [
        .package(url: "https://github.com/PsychQuant/che-mcp-kit-swift.git", .upToNextMinor(from: "0.3.0"))
    ],
    targets: [
        .executableTarget(
            name: "CheXcodeMCP",
            dependencies: [
                .product(name: "CheMCPKit", package: "che-mcp-kit-swift")
            ],
            path: "Sources/CheXcodeMCP"
        ),
        .testTarget(
            name: "CheXcodeMCPTests",
            dependencies: ["CheXcodeMCP"],
            path: "Tests/CheXcodeMCPTests"
        )
    ]
)
