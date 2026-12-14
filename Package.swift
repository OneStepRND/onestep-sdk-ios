// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "OneStepSDK",
    products: [
        .library(name: "OneStepSDK", targets: ["OneStepSDK"]),
        .library(name: "OneStepPrivateDataTransfer", targets: ["OneStepPrivateDataTransfer"]),
    ],
    targets: [
        .binaryTarget(
            name: "OneStepSDK",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21/OneStepSDK.xcframework.zip",
            checksum: "576d5acea0981d6cf2c447d2f0625db9e36dec198433a5a613688f57c1c9206a"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "21ba3a3144d912ed0812453c3bc4517f72d96af28ed3b33e95943f7c748d54bf"
        ),
    ]
)
