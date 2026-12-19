// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "CoreLayout",
    platforms: [
        .iOS(.v15),
        .tvOS(.v15)
    ],
    products: [
        .library(name: "CoreLayout", targets: ["CoreLayout"])
    ],
    targets: [
        .target(name: "CoreLayout", path: "CoreLayout"),
        .testTarget(name: "CoreLayoutTests", dependencies: ["CoreLayout"], path: "CoreLayoutTests")
    ]
)
