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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.20-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "cd2dce7590fc362286267b5a7ec151e3c615e3f826ea054a87375c1a1b598584"
        ),
    ]
)
