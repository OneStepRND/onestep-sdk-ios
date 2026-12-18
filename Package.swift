// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "OneStepSDK",
    products: [
        .library(name: "OneStepSDK", targets: ["OneStepSDK"]),
        .library(name: "OneStepVPN", targets: ["OneStepVPN"]),
    ],
    targets: [
        .binaryTarget(
            name: "OneStepSDK",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.1-snapshot/OneStepSDK.xcframework.zip",
            checksum: "9c0103f070270dc357c340a4d2764d15c147ebfaba35025321bb67306aa465ee"
        ),
        .binaryTarget(
            name: "OneStepVPN",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.1-snapshot/OneStepVPN.xcframework.zip",
            checksum: "7771787e47f747899017c26a2d810b08170a224254b74d1a04ef67b77dd888ba"
        ),
    ]
)
