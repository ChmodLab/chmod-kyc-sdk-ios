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
            url: "https://github.com/ChmodLab/chmod-kyc-sdk-ios/releases/download/chmod-kyc-sdk-ios-v1.0.0/ChmodKycKit.xcframework.zip",
            checksum: "e943a86662e46719823dd6bb2617e007c64b4a7eddbee01c6c8f740c4189b1c3"
        ),
        .binaryTarget(
            name: "ChmodLivenessIOS",
            url: "https://github.com/ChmodLab/chmod-kyc-sdk-ios/releases/download/chmod-liveness-ios-v1.0.0/ChmodLivenessIOS.xcframework.zip",
            checksum: "cb2f0790fdc0460e4c23e4fa22e0d58dbf295d0828d998ef0c49a380cbcc534f"
        )
    ]
)
