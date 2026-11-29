// swift-tools-version:5.9

import PackageDescription

let mainURL = "https://sf3-fe-tos.pglstatp-toutiao.com/obj/csj-sdk-static/Debug"

let package = Package(
    name: "GMSigmobAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(
            name: "GMSigmobAdapter",
            targets: ["GMSigmobAdapter"]
        )
    ],
    dependencies: [
        .package(url: "git@github.com:HCongByte/Ads-CN.git", from: "7.9.10")
    ],
    targets: [
        .binaryTarget(
            name: "GMSigmobAdapter",
            url: "\(mainURL)/CSJMSigmobAdapter/5.1.4.0/CSJMSigmobAdapter.zip",
            checksum: "54b1d329d601995bac2f00fb1190b31265338868b45b6cf2d8b5ea58a49b74cd"
        ),
        .testTarget(
            name: "GMSigmobAdapterTests",
            dependencies: ["GMSigmobAdapter"]
        )
    ]
)
