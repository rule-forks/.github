// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "App",
    dependencies: [
        .package(url: "https://github.com/square/Valet", from: "5.1.1")
    ],
    targets: [
        .target(name: "App", dependencies: [.product(name: "Valet", package: "Valet")]),
        .testTarget(name: "AppTests", dependencies: ["App", .product(name: "Valet", package: "Valet")]),
    ]
)
