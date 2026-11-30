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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.13-core/OneStepSDK.xcframework.zip",
            checksum: "31c2846d9db7842943d6842b53e0384455a2477510f29551ab20b2a7d95529e1"
        ),
    ]
)
