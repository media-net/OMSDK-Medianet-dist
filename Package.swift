// swift-tools-version: 5.9
// OMSDK_Medianet — IAB Open Measurement SDK, Media.net vendor prefix, DYNAMIC build.
// Version 1.5.5.
//
// The 1.5.5 asset is byte-identical to the legacy `omsdk-medianet-1.5.5` release
// on media-net/ios-packages (same SPM checksum), re-hosted here as the single
// canonical SPM home.
//
// IMPORTANT — single-identity rule: this is the ONLY package in the media.net
// iOS ecosystem that declares the `OMSDK_Medianet` binaryTarget. Every other
// package (MediaNetAdSDK-dist, the ios-packages renderer manifest, FoxSDK) must
// reference it via
//   .product(name: "OMSDK_Medianet", package: "omsdk-medianet-dist")
// so SwiftPM sees one target identity across the graph and apps embed exactly
// one OMID dylib (avoids duplicate `OMIDMedianet*` ObjC class registration).

import PackageDescription

let package = Package(
    name: "OMSDK_Medianet",
    platforms: [
        .iOS(.v11),
        .tvOS(.v11)
    ],
    products: [
        .library(
            name: "OMSDK_Medianet",
            targets: ["OMSDK_Medianet"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "OMSDK_Medianet",
            url: "https://github.com/media-net/OMSDK-Medianet-dist/releases/download/1.5.5/OMSDK_Medianet.xcframework.zip",
            checksum: "2150099930947c9e4ae8c15d054396d984b3983738f0b80e743a9806a5da120a"
        )
    ]
)
