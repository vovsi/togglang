// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Togglang",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "Togglang",
            path: "Sources/Togglang"
        )
    ]
)
