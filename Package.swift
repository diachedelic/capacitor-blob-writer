// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorBlobWriter",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorBlobWriter",
            targets: ["BlobWriterPlugin"]
        )
    ],
    dependencies: [
        .package(
            name: "capacitor-ios",
            path: "example/ios/App/CapApp-SPM/symlinks/capacitor-ios"
        ),
        .package(
            url: "https://github.com/ubiregiinc/GCDWebServer.git",
            revision: "a206ce627d5a612494e1d0b77b14ccfd582c528e"
        )
    ],
    targets: [
        .target(
            name: "BlobWriterPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-ios"),
                .product(name: "GCDWebServers", package: "GCDWebServer")
            ],
            path: "ios/Plugin/Swift"
        )
    ]
)
