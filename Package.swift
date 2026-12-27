// swift-tools-version:5.9
// Swift Package for the HiTechCloud Cloud GPU SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudGpu",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudGpu", targets: ["HiTechCloudGpu"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudGpu",
            path: "swift/Sources/HiTechCloudGpu"
        ),
        .testTarget(
            name: "HiTechCloudGpuTests",
            dependencies: ["HiTechCloudGpu"],
            path: "swift/Tests/HiTechCloudGpuTests"
        ),
        .executableTarget(
            name: "HiTechCloudGpuExample",
            dependencies: ["HiTechCloudGpu"],
            path: "swift/Examples/Basic"
        ),
    ]
)
