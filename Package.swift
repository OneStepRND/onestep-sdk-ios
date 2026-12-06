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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.16/OneStepSDK.xcframework.zip",
            checksum: "3d4077c7b29f1afdf492dadb93f72af2a86e74029dd9db49849e5a907f1b369e"
        ),
        .binaryTarget(
            name: "OneStepPrivateDataTransfer",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.4.16/OneStepPrivateDataTransfer.xcframework.zip",
            checksum: "b924e52409191d0ae62515ccc1e3a3acdd9b89c0c5bcae129f910bbec8a20735"
        ),
    ]
)
