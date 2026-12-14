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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21-snapshot/OneStepSDK.xcframework.zip",
            checksum: "663a9d1c98889bfd6d2d181fcdca466de2e412c7f4f311c044217305dd3f933f"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21-snapshot/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "4fb29e8e5f764247e45ca382812c0725f357cb2a4460bef9201c41776dc20c15"
        ),
    ]
)
