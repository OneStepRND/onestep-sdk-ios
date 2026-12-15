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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.22-core/OneStepSDK.xcframework.zip",
            checksum: "667ce34e87b15638bf308f6e53c92bee945ba030c1c5b2453b37543edf22e1d7"
        ),
    ]
)
