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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.2-snapshot/OneStepSDK.xcframework.zip",
            checksum: "571fbdc7778d60aeb7fa7e80b8568ac8294d8b6168116e5482bf5d9391b845c6"
        ),
        .binaryTarget(
            name: "OneStepVPN",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.2-snapshot/OneStepVPN.xcframework.zip",
            checksum: "08db96fd8dbbe5259e48f16e1e51e3a67e7c72d790075f5341d3762596f3eca4"
        ),
    ]
)
