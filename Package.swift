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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.12/OneStepSDK.xcframework.zip",
            checksum: "9a7db94eaf43644c4751ec2ad438b7d488c756a1718d5add7d8a9096991fc169"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.12/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "1c82b907d75cbcc376a8dde40c4c126c794024b91c5aafc4e7669b7b2cb78407"
        ),
    ]
)
