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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.14/OneStepSDK.xcframework.zip",
            checksum: "5d0ef5c683671b10977545021d3f6acbdf92d59c26b5316efed4fe88d003bca7"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.14/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "290fe25174bc818397cb4bf919157481aad6c4c13e08b48c71b32fb10fc51323"
        ),
    ]
)
