// swift-tools-version:5.9
import PackageDescription

// Public repo: SwiftPM resolves it, binaries included, with no token.
let package = Package(
    name: "ChmodKyc",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "ChmodKyc", targets: ["ChmodKyc"])
    ],
    targets: [
        .target(
            name: "ChmodKyc",
            dependencies: ["ChmodKycKit", "ChmodLivenessIOS"]
        ),
        .binaryTarget(
            name: "ChmodKycKit",
            url: "https://github.com/ChmodLab/chmod-kyc-sdk-ios/releases/download/chmod-kyc-sdk-ios-v1.2.0/ChmodKycKit.xcframework.zip",
            checksum: "b1a5d1012de82c94cce2af5986666bb687d7e228b84a2e787402b8fac677ea76"
        ),
        .binaryTarget(
            name: "ChmodLivenessIOS",
            url: "https://github.com/ChmodLab/chmod-kyc-sdk-ios/releases/download/chmod-liveness-ios-v1.0.0/ChmodLivenessIOS.xcframework.zip",
            checksum: "15d3eeab70e881337340d9ea6a9ce608646c1d6abbe11133c10638f6fc29d847"
        )
    ]
)
