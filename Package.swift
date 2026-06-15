// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "BlackjackTrainer",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "BlackjackTrainer",
            targets: ["BlackjackTrainer"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/supabase/supabase-swift",
            from: "2.0.0"
        )
    ],
    targets: [
        .target(
            name: "BlackjackTrainer",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift")
            ]
        ),
        .testTarget(
            name: "BlackjackTrainerTests",
            dependencies: ["BlackjackTrainer"]
        )
    ]
)
