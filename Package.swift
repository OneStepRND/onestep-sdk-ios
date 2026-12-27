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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.3-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "757acfeec9653d3aac90fbede1b347cf65702c5b92edbab744f6ff9ab8f00217"
        ),
    ]
)
