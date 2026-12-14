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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.21-core/OneStepSDK.xcframework.zip",
            checksum: "91749a096269abcf2da69d8890a186c33e2a904fc28996bb0249ae919c7ce36a"
        ),
    ]
)
