// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "MicroInteractionsKit",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "MicroInteractionsKit",
            targets: ["MicroInteractionsKit"]
        )
    ],
    targets: [
        .target(
            name: "MicroInteractionsKit"
        )
    ]
)
