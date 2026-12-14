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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.20-snapshot/OneStepSDK.xcframework.zip",
            checksum: "78b5d93d270d5ee06d546e08163f8be83bbf18818cf521585a5a15efd773781f"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.20-snapshot/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "e2d40f222d76cc074e32f133583c01f41197078ff2a3d957ef19f68e084d7d08"
        ),
    ]
)
