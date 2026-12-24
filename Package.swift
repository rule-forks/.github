// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "App",
    platforms: [.macOS("27.0"), .iOS("27.0")],
    dependencies: [
        .package(url: "https://github.com/rule-forks/square-Valet", branch: "main")
    ],
    targets: [
        .target(name: "App", dependencies: [.product(name: "Valet", package: "square-Valet")]),
        .testTarget(name: "AppTests", dependencies: ["App", .product(name: "Valet", package: "square-Valet")]),
    ]
)
