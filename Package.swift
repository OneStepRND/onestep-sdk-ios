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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.13/OneStepSDK.xcframework.zip",
            checksum: "5dea487240e3ab2f6758a688fbb7576b8819311457cbb9dcd379b5c93402fab4"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.13/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "a36c8c22c3fcd7a507a7bfbc58525d5ad705f0c27872ce7db359b31b8a679a94"
        ),
    ]
)
