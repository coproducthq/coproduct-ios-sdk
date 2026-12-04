// swift-tools-version: 6.0
// Generated from coproduct-client-sdks, where the SDK is developed. Edit it there

import PackageDescription

let package = Package(
    name: "Coproduct",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "Coproduct",
            targets: ["Coproduct"]
        ),
        .library(
            name: "CoproductLocation",
            targets: ["CoproductLocation"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "coproduct_ffi_uniffiFFI",
            url: "https://github.com/coproducthq/coproduct-ios-sdk/releases/download/1.0.0/coproduct_ffi_uniffiFFI.xcframework.zip",
            checksum: "eb183678c815ad8d10375f523865173b936600947c725f52c34d13a71108c921"
        ),
        // Generated bindings, kept out of the products so a plain import of
        // Coproduct does not surface the raw generated API
        .target(
            name: "CoproductFFI",
            dependencies: ["coproduct_ffi_uniffiFFI"]
        ),
        .target(
            name: "Coproduct",
            dependencies: ["CoproductFFI"],
            resources: [
                .copy("PrivacyInfo.xcprivacy"),
            ]
        ),
        .target(
            name: "CoproductLocation",
            dependencies: ["Coproduct"],
            resources: [
                .copy("PrivacyInfo.xcprivacy"),
            ]
        ),
    ],
    swiftLanguageModes: [.v5]
)
