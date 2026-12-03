// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorTips",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorTips",
            targets: ["CapacitorTipsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorTipsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorTipsPlugin"),
        .testTarget(
            name: "CapacitorTipsPluginTests",
            dependencies: ["CapacitorTipsPlugin"],
            path: "ios/Tests/CapacitorTipsPluginTests")
    ]
)