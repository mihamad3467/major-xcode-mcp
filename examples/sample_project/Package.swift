// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SampleCore",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "SampleCore", type: .dynamic, targets: ["SampleCore"]),
    ],
    targets: [
        .target(name: "SampleCore"),
    ]
)
