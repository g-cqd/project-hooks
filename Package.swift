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
            revision: "bfe329aea0d7670ebfa3c29bc825500bfbc4f82e"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiJSON.git",
            revision: "c8d5988a5964b046c94bb13260d3bfd5402ba334"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiHMMML.git",
            revision: "711d126aa84ef291da29365a8adf3952290a68fd"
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
