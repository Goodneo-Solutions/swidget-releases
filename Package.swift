// swift-tools-version: 5.9
// sWidget for iOS and macOS: SwidgetView, the widget configured in the Superroute back office, as a prebuilt
// XCFramework over sApp (SApp, SAppUI) and the sLocker customer kit (SLockerCustomer, SLockerUI).
// Documentation: https://open.superroute.ca/developer/swidget
import PackageDescription

let package = Package(
    name: "SWidget",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "SWidget", targets: ["SWidget", "SWidgetKits"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Goodneo-Solutions/sapp-releases", from: "0.2.5"),
        .package(url: "https://github.com/Goodneo-Solutions/slocker-customer-releases", from: "0.2.1"),
    ],
    targets: [
        .binaryTarget(
            name: "SWidget",
            url: "https://github.com/Goodneo-Solutions/swidget-releases/releases/download/0.2.10/SWidget.xcframework.zip",
            checksum: "231b28bd4dd8b867c7097fef6c99ce2684e0759d2f4da4576cfa0e3fb22c5574"
        ),
        // A binary target cannot name dependencies: this empty target brings the kits into the product.
        .target(
            name: "SWidgetKits",
            dependencies: [
                .product(name: "SAppUI", package: "sapp-releases"),
                .product(name: "SLockerUI", package: "slocker-customer-releases"),
            ],
            path: "Sources/SWidgetKits"
        ),
    ]
)
