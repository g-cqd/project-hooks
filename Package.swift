// swift-tools-version: 6.3
import PackageDescription

let package = Package(
    name: "ProjectHooks",
    platforms: [
        .macOS(.v15)
    ],
    products: [
        .library(name: "GitHooksCore", targets: ["GitHooksCore"]),
        .executable(name: "project-hooks", targets: ["GitHooksCLI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.8.2"),
        .package(url: "https://github.com/g-cqd/Aemi.git", from: "0.1.14"),
        .package(
            url: "https://github.com/g-cqd/AemiRegex.git",
            from: "0.1.3"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiJSON.git",
            from: "0.2.12"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiHMMML.git",
            from: "0.1.6"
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
                .product(name: "AemiDigest", package: "Aemi"),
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
