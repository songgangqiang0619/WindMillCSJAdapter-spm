// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillCSJAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "CSJAdapter", targets: ["CSJAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "7.9.9")
    ],
    targets: [
        .binaryTarget(name: "WindMillCSJAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/621b5673511dd66935df79dcb927655dfc10a8a91ac823c759d62ab75218212d/WindMillCSJAdapter.xcframework.zip", checksum: "621b5673511dd66935df79dcb927655dfc10a8a91ac823c759d62ab75218212d"),
        .target(name: "CSJAdapterSupport", dependencies: [
            .target(name: "WindMillCSJAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "BUAdSDK", package: "ads-cn")
        ])
    ]
)
