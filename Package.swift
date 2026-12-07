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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.17/OneStepSDK.xcframework.zip",
            checksum: "dda49772e430790c5b0d3bd6d254a0ac5fef1e84f4db941bb89fcdb850545653"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.17/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "17156283f43ee47b900e636d05f68f756719528b21efac3579301fb7aaf6313e"
        ),
    ]
)
