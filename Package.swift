// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "ProjectHooks",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .library(name: "GitHooksCore", targets: ["GitHooksCore"]),
        .executable(name: "project-hooks", targets: ["GitHooksCLI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.8.2"),
        .package(
            url: "https://github.com/g-cqd/AemiRegex.git",
            revision: "630a18770e4d52eb2d295fac3d55f239a1a4b66f"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiJSON.git",
            revision: "b165e4572ab19f16899885cc9b7293ccf5181b53"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiHMMML.git",
            revision: "f4ac7821d4fcdd15297e261c6efdcba891a9c9d0"
        ),
    ],
    targets: [
        .target(
            name: "GitHooksCore",
            dependencies: [
                .product(name: "AemiYAML", package: "AemiHMMML"),
                .product(name: "AemiJSON", package: "AemiJSON"),
                .product(name: "AemiRegex", package: "AemiRegex"),
            ],
        ),
        .executableTarget(
            name: "GitHooksCLI",
            dependencies: [
                "GitHooksCore",
                .product(name: "AemiJSON", package: "AemiJSON"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
        ),
        .testTarget(
            name: "GitHooksCoreTests",
            dependencies: ["GitHooksCore"],
        ),
        .testTarget(
            name: "GitHooksCLITests",
            dependencies: ["GitHooksCLI", "GitHooksCore"],
        ),
    ],
)
