import Foundation
import CoreGraphics

let size: CGFloat = 1024
let url = NSURL(fileURLWithPath: "/Users/drfcozapata/Sites/MacBook/Sudoku/Sources/Resources/Assets.xcassets/AppIcon.appiconset/icon-1024.png") as URL

// Create bitmap context
let colorSpace = CGColorSpaceCreateDeviceRGB()
let bytesPerPixel = 4
let bytesPerRow = bytesPerPixel * Int(size)
let bitsPerComponent = 8
guard let context = CGContext(data: nil,
    width: Int(size),
    height: Int(size),
    bitsPerComponent: bitsPerComponent,
    bytesPerRow: bytesPerRow,
    space: colorSpace,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
    fatalError("Could not create context")
}

// MARK: - Background gradient
let topColor = CGColor(red: 0.25, green: 0.45, blue: 0.85, alpha: 1.0)
let bottomColor = CGColor(red: 0.15, green: 0.30, blue: 0.65, alpha: 1.0)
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

// MARK: - Grid pattern
let padding: CGFloat = 140
let gridSize = size - padding * 2
let cellSize = gridSize / 9

for i in 0...9 {
    let pos = padding + CGFloat(i) * cellSize
    let lineWidth: CGFloat = (i % 3 == 0) ? 3 : 1
    context.setLineWidth(lineWidth)
    context.setStrokeColor(CGColor(white: 1.0, alpha: 0.08))
    
    // Vertical
    context.move(to: CGPoint(x: pos, y: padding))
    context.addLine(to: CGPoint(x: pos, y: padding + gridSize))
    context.strokePath()
    
    // Horizontal
    context.move(to: CGPoint(x: padding, y: pos))
    context.addLine(to: CGPoint(x: padding + gridSize, y: pos))
    context.strokePath()
}

// MARK: - Given numbers with cell backgrounds
let givenNumbers: [(Int, Int, Int)] = [
    (0, 0, 5), (1, 2, 8), (2, 5, 3), (3, 1, 7),
    (4, 4, 6), (5, 7, 2), (6, 3, 9), (7, 6, 4), (8, 8, 1)
]

for (r, c, num) in givenNumbers {
    let x = padding + CGFloat(c) * cellSize
    let y = padding + CGFloat(r) * cellSize
    let margin: CGFloat = 4
    
    // Cell background
    let cellRect = CGRect(x: x + margin, y: y + margin, width: cellSize - margin * 2, height: cellSize - margin * 2)
    let cellPath = CGPath(roundedRect: cellRect, cornerWidth: 8, cornerHeight: 8, transform: nil)
    context.addPath(cellPath)
    context.setFillColor(CGColor(white: 1.0, alpha: 0.15))
    context.fillPath()
    
    // Number text
    let text = String(num)
    let fontSize = cellSize * 0.55
    let attrs: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: fontSize, weight: .bold),
        .foregroundColor: NSColor.white
    ]
    let textSize = text.size(withAttributes: attrs)
    let textPoint = CGPoint(x: x + (cellSize - textSize.width) / 2,
                            y: y + (cellSize - textSize.height) / 2)
    text.draw(at: textPoint, withAttributes: attrs)
}

// MARK: - Large subtle "S" watermark
let largeFontSize: CGFloat = size * 0.35
let letter = "S"
let letterAttrs: [NSAttributedString.Key: Any] = [
    .font: NSFont.boldSystemFont(ofSize: largeFontSize),
    .foregroundColor: NSColor(white: 1.0, alpha: 0.06)
]
let letterSize = letter.size(withAttributes: letterAttrs)
let letterPoint = CGPoint(x: (size - letterSize.width) / 2, y: (size - letterSize.height) / 2)
letter.draw(at: letterPoint, withAttributes: letterAttrs)

// MARK: - Save PNG
guard let cgImage = context.makeImage(),
      let destination = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) else {
    fatalError("Could not create image destination")
}
CGImageDestinationAddImage(destination, cgImage, nil)
CGImageDestinationFinalize(destination)

print("Icon generated successfully!")
