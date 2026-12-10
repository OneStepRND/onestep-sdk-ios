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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.18-snapshot/OneStepSDK.xcframework.zip",
            checksum: "05d0985a4c082342eb7b568c35e8fecc1b1f526f2d60daaccb84199b56d9aaf4"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.18-snapshot/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "bc2d3997887ef0af327b734a227b3a019760c35e209390a67a9091db394c6303"
        ),
    ]
)
