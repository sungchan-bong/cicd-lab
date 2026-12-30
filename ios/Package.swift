// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "TodoApp",
    platforms: [.iOS(.v17), .macOS(.v14)],
    targets: [
        .target(name: "TodoApp"),
        .testTarget(name: "TodoAppTests", dependencies: ["TodoApp"]),
    ]
)
