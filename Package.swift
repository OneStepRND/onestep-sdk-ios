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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.1-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "19f3b67b3f89e2ad7439900e8ab885476761a8d2244c9458e1f99d6d298d6501"
        ),
    ]
)
