// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MacMiga",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "MacMigaCore", targets: ["MacMigaCore"]),
        .executable(name: "MacMiga", targets: ["MacMiga"])
    ],
    dependencies: [
        .package(url: "https://github.com/AgentiLoop/M68K.git", from: "1.1.0"),
        .package(url: "https://github.com/AgentiLoop/AutoUpdateKit.git", from: "1.1.0")
    ],
    targets: [
        .target(name: "MacMigaCore", dependencies: [.product(name: "M68K", package: "M68K")]),
        .executableTarget(name: "MacMiga", dependencies: ["MacMigaCore",
                                                          .product(name: "AutoUpdateKit", package: "AutoUpdateKit")]),
        .executableTarget(name: "KickstartProbe", dependencies: ["MacMigaCore"], path: "Tools"),
        .executableTarget(name: "MakeHardfile", dependencies: ["MacMigaCore"]),
        .testTarget(name: "MacMigaCoreTests", dependencies: ["MacMigaCore"], resources: [.copy("Fixtures")])
    ]
)
