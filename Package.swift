// swift-tools-version:5.7.1
import PackageDescription

let realmVersion = "20.0.4"

// Generate checksum with `swift package compute-checksum Realm.spm.zip`
let realmChecksum = "0b7cc34b1bf28d4e6e93bde58c567d0448248cfd9169f0033480704f2b92f379"

let package = Package(
    name: "Realm",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "Realm",
            targets: ["Realm"])
    ],
    targets: [
        .binaryTarget(
            name: "Realm",
            url: "https://github.com/realm/realm-swift/releases/download/v\(realmVersion)/Realm.spm.zip",
            checksum: realmChecksum
        ),
    ]
)