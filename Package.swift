// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "CapacitorLocalLlm",
    platforms: [.iOS("18.4")],
    products: [
        .library(
            name: "RdlaboCapacitorLocalLlm",
            targets: ["LocalLLMPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0-rc.1")
    ],
    targets: [
        .target(
            name: "LocalLLMPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/LocalLLMPlugin"),
        .testTarget(
            name: "LocalLLMPluginTests",
            dependencies: ["LocalLLMPlugin"],
            path: "ios/Tests/LocalLLMPluginTests")
    ]
)
