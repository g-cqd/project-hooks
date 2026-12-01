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
            revision: "40377392114d22be1af942a03b4fb8d235026363"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiJSON.git",
            revision: "1889f9e4697a39df43ef8c1ddaae66b60d008e02"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiHMMML.git",
            revision: "6c6c82510de5f34eac271b2b30a495c74c1dd8ce"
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
