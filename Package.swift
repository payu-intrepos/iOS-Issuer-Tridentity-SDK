// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let VERSION_ANALYTICS_KIT: PackageDescription.Version = "4.0.2"
let VERSION_CRASH_REPORTER: PackageDescription.Version = "4.0.2"
let VERSION_NETWORK_REACHABILITY: PackageDescription.Version = "2.1.1"

let package = Package(
    name: "Issuer-Tridentity-SDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "Issuer-Tridentity-SDK",
            targets: ["IssuerTridentitySDKWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/payu-intrepos/PayUAnalytics-iOS.git", from: VERSION_ANALYTICS_KIT),
        .package(url: "https://github.com/payu-intrepos/PayUCrashReporter-iOS.git", from: VERSION_CRASH_REPORTER),
        .package(url: "https://github.com/payu-intrepos/PayUNetworkReachability-iOS.git", from: VERSION_NETWORK_REACHABILITY)
    ],
    targets: [
        .binaryTarget(name: "IssuerTridentitySDK", path: "./TridentitySDK.xcframework"),
        .binaryTarget(
                    name: "PayUliboqs",
                    path: "./PayUliboqs.xcframework"
                ),
        .target(
            name: "IssuerTridentitySDKWrapper",
            dependencies: [
                "IssuerTridentitySDK",
                "PayUliboqs",
                .product(name: "PayUIndia-Analytics", package: "PayUAnalytics-iOS"),
                .product(name: "PayUIndia-CrashReporter", package: "PayUCrashReporter-iOS"),
                .product(name: "PayUIndia-NetworkReachability", package: "PayUNetworkReachability-iOS")
            ],
            path: "Sources/IssuerTridentitySDKWrapper"
        )
    ]
)
