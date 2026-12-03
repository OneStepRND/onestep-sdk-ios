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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.15-core/OneStepSDK.xcframework.zip",
            checksum: "12c2e9297faf552c46341e63e8cf103434898b1b9f9cd8a3cd2cf77cd9e56f97"
        ),
    ]
)
