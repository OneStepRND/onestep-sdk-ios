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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.19-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "84d9bcdacf145bf8eadcf9cfe8f21bd0ff74f6e0de86b6e93556a0461d5d97b0"
        ),
    ]
)
