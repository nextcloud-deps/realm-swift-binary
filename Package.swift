// swift-tools-version:5.7.1
import PackageDescription

let realmVersion = "20.0.5"
let realmSwiftXcodeVersion = "26.5"

// Generate checksum with `swift package compute-checksum Realm.spm.zip`
let realmChecksum = "3598552815548c4ef583e53ee84ffc3c8d2233fd0eedad1303f59f6ef5b798cc"
let realmSwiftChecksum = "cfc9f0e708287cf8805bd01eddcdbd4cfe0a6cba9413ea391a99a77b4e913d93"

let package = Package(
    name: "Realm",
    platforms: [
        .iOS(.v16),
    ],
    products: [
        .library(
            name: "Realm",
            targets: ["Realm"]),
        .library(
            name: "RealmSwift",
            targets: ["RealmSwift"]),            
    ],
    targets: [
        .binaryTarget(
            name: "Realm",
            url: "https://github.com/realm/realm-swift/releases/download/v\(realmVersion)/Realm.spm.zip",
            checksum: realmChecksum
        ),
        .binaryTarget(
            name: "RealmSwift",
            url: "https://github.com/realm/realm-swift/releases/download/v\(realmVersion)/RealmSwift@\(realmSwiftXcodeVersion).spm.zip",
            checksum: realmSwiftChecksum
        ),        
    ]
)