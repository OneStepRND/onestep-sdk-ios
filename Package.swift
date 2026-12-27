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
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.3-snapshot/OneStepSDK.xcframework.zip",
            checksum: "42848c073af6c4e985e27bf27064c5e479f7af98dbe3639a9f8c59535a8232ad"
        ),
        .binaryTarget(
            name: "OneStepVPN",
            url: "https://github.com/OneStepRND/onestep-sdk-ios/releases/download/2.5.3-snapshot/OneStepVPN.xcframework.zip",
            checksum: "29544e39c978052a0315028af55fc031a118e702c0a839ade8c2b914fb15cb7f"
        ),
    ]
)
