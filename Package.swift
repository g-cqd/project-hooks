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
            revision: "ae87104c775b6c468e8f283bd5e699aff7090c53"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiJSON.git",
            revision: "cb67fc89c93e2897f8939c5c59a53aa07025f497"
        ),
        .package(
            url: "https://github.com/g-cqd/AemiHMMML.git",
            revision: "2ddd64cf69ce4dd4042f6111160fe52651c7247e"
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
