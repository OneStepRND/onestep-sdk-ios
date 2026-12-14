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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21-snapshot-core/OneStepSDK.xcframework.zip",
            checksum: "c171f833b77f2255f2284341ca34ae8235905d851ebe1c48c8e67879373b4faa"
        ),
    ]
)
