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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.14-core/OneStepSDK.xcframework.zip",
            checksum: "5787acd6159829c7c9fc13e23485958516f0f34ae4a96e6902910575eaab3d34"
        ),
    ]
)
