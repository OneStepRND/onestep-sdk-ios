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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.16-core/OneStepSDK.xcframework.zip",
            checksum: "d331736dbefbcb271aa396bcb4d14bbb2aac2051d132b1148d592b8b1262434e"
        ),
    ]
)
