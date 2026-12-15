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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.22/OneStepSDK.xcframework.zip",
            checksum: "6f7b3cefb2c7c5fb7a0e18afa8426653d12146ca6d5b688661680c47c1386f50"
        ),
        .binaryTarget(
            name: "OneStepVPN",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.22/OneStepVPN.xcframework.zip",
            checksum: "f426968244942a10e82973be5700a90a2184ca456d4fa1642797ba406e16fb46"
        ),
    ]
)
