// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "OneStepSDK",
    products: [
        .library(name: "OneStepSDK", targets: ["OneStepSDK"]),
        .library(name: "OneStepPrivateDataTransfer", targets: ["OneStepPrivateDataTransfer"]),
    ],
    targets: [
        .binaryTarget(
            name: "OneStepSDK",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.15/OneStepSDK.xcframework.zip",
            checksum: "a51825899684f10389d0998f02e1ab4bb50b70fd405ba4a68c4f05a00eb0da4e"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.15/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "5a1526010b5afe439d18aedbe1b45b94fcd79083a08e19f9688c4b3f02c959f2"
        ),
    ]
)
