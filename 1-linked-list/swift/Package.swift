// swift-tools-version: 6.4

import Foundation
import PackageDescription

let testingPluginPath =
    ProcessInfo.processInfo.environment["DEVELOPER_DIR"].map {
        $0 + "/usr/lib/swift/host/plugins/testing"
    } ?? "/Library/Developer/CommandLineTools/usr/lib/swift/host/plugins/testing"

let package = Package(
    name: "LinkedList",
    products: [
        .library(
            name: "LinkedList",
            targets: ["LinkedList"]
        ),
    ],
    targets: [
        .target(name: "LinkedList"),
        .testTarget(
            name: "LinkedListTests",
            dependencies: ["LinkedList"],
            swiftSettings: [
                .unsafeFlags(["-plugin-path", testingPluginPath])
            ]
        ),
    ]
)
