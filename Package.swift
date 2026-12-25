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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.2-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "268df9b193f4ce8d3df1a675a3784171db1672590755576e344a65c9a8a1cf34"
        ),
    ]
)
