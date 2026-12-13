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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.19-snapshot/OneStepSDK.xcframework.zip",
            checksum: "dc497e3cd7f38a691d7127489ec2631725adb4f64fd65423e3a76518baf1ea4e"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.19-snapshot/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "033e3fa506d243c481e1825efbb936fde2911a599630c7315f0b9b7a172a9236"
        ),
    ]
)
