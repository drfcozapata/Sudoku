// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Sudoku",
    platforms: [
        .macOS(.v14)
    ],
    targets: [
        // No executable targets - this is a SwiftUI app built with xcodebuild
    ]
)
