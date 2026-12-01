// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorRudderstack",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorRudderstack",
            targets: ["RudderStackPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/rudderlabs/rudder-sdk-ios.git", from: "2.6.0")
    ],
    targets: [
        .target(
            name: "RudderStackPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "Rudder", package: "rudder-sdk-ios")
            ],
            path: "ios/Sources/RudderStackPlugin"),
        .testTarget(
            name: "RudderStackPluginTests",
            dependencies: ["RudderStackPlugin"],
            path: "ios/Tests/RudderStackPluginTests")
    ]
)
