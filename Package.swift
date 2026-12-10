// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "OneStepSDK",
    products: [
        .library(name: "OneStepSDK", targets: ["OneStepSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "OneStepSDK",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.18-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "f0a96ae3ff7805bb7046b586b3a29ad1e6663aff6f632568fef73b7cd6ec6a00"
        ),
    ]
)
