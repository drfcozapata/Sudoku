import Foundation
import CoreGraphics

let size: CGFloat = 1024
let outputPath = "/Users/drfcozapata/Sites/MacBook/Sudoku/Sources/Resources/Assets.xcassets/AppIcon.appiconset/icon-1024.png"

// Create bitmap context
let colorSpace = CGColorSpaceCreateDeviceRGB()
guard let context = CGContext(data: nil,
    width: Int(size),
    height: Int(size),
    bitsPerComponent: 8,
    bytesPerRow: 4 * Int(size),
    space: colorSpace,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
    fatalError("Could not create context")
}

// MARK: - Background gradient
let topColor = CGColor(red: 0.25, green: 0.45, blue: 0.85, alpha: 1.0)!
let bottomColor = CGColor(red: 0.15, green: 0.30, blue: 0.65, alpha: 1.0)!
let gradient = CGGradient(colorsSpace: colorSpace, colors: [topColor, bottomColor] as CFArray, locations: [0.0, 1.0])!
context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: size), end: CGPoint(x: size, y: 0), options: [])

// MARK: - Rounded rect clip
let cornerRadius: CGFloat = 220
let rectPath = CGPath(roundedRect: CGRect(x: 0, y: 0, width: size, height: size),
                       cornerWidth: cornerRadius, cornerHeight: cornerRadius, transform: nil)
context.addPath(rectPath)
context.clip()

// Redraw gradient after clip
context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: size), end: CGPoint(x: size, y: 0), options: [])

// MARK: - Sudoku grid
let padding: CGFloat = 160
let gridSize = size - padding * 2
let cellSize = gridSize / 9

// Grid lines
for i in 0...9 {
    let pos = padding + CGFloat(i) * cellSize
    let lw: CGFloat = (i % 3 == 0) ? 4 : 1
    context.setLineWidth(lw)
    context.setStrokeColor(CGColor(white: 1.0, alpha: (i % 3 == 0) ? 0.25 : 0.12))
    
    context.move(to: CGPoint(x: pos, y: padding))
    context.addLine(to: CGPoint(x: pos, y: padding + gridSize))
    context.strokePath()
    
    context.move(to: CGPoint(x: padding, y: pos))
    context.addLine(to: CGPoint(x: padding + gridSize, y: pos))
    context.strokePath()
}

// MARK: - Draw some number cells (as simple white circles with numbers)
let numbers: [(Int, Int, String)] = [
    (0, 0, "5"), (1, 2, "8"), (2, 5, "3"),
    (4, 4, "6"), (6, 3, "9"), (8, 8, "1")
]

for (r, c, num) in numbers {
    let x = padding + CGFloat(c) * cellSize
    let y = padding + CGFloat(r) * cellSize
    
    // Cell background circle
    let circleCenter = CGPoint(x: x + cellSize / 2, y: y + cellSize / 2)
    let circleRadius = cellSize * 0.4
    context.setFillColor(CGColor(white: 1.0, alpha: 0.2))
    context.fillEllipse(in: CGRect(x: circleCenter.x - circleRadius, y: circleCenter.y - circleRadius,
                                    width: circleRadius * 2, height: circleRadius * 2))
}

// MARK: - Center Sudoku "9" as hero element
let heroCellSize = cellSize * 1.8
let heroX = (size - heroCellSize) / 2
let heroY = (size - heroCellSize) / 2

// Hero cell background
let heroRect = CGRect(x: heroX, y: heroY, width: heroCellSize, height: heroCellSize)
let heroPath = CGPath(roundedRect: heroRect, cornerWidth: 24, cornerHeight: 24, transform: nil)
context.addPath(heroPath)
context.setFillColor(CGColor(white: 1.0, alpha: 0.25))
context.fillPath()

// Hero cell border
context.addPath(heroPath)
context.setStrokeColor(CGColor(white: 1.0, alpha: 0.5))
context.setLineWidth(3)
context.strokePath()

// MARK: - Save PNG
guard let cgImage = context.makeImage(),
      let destination = CGImageDestinationCreateWithURL(URL(fileURLWithPath: outputPath) as CFURL, "public.png" as CFString, 1, nil) else {
    fatalError("Could not create image destination")
}
CGImageDestinationAddImage(destination, cgImage, nil)
CGImageDestinationFinalize(destination)

print("✅ Icon generated at: \(outputPath)")
