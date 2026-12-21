// Zeichnet das App-Symbol (rotes Segel auf Board über blauem Wasser) in allen Größen für Mac und iPhone
// und schreibt sie in FoilRacing/Assets.xcassets/AppIcon.appiconset.
// Aufruf im Ordner swift-app:  swift Werkzeuge/make-icons.swift   (optional – die Symbole liegen schon bei)
import AppKit

let out = URL(fileURLWithPath: "FoilRacing/Assets.xcassets/AppIcon.appiconset", isDirectory: true)
try FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)

/// Zeichnet das Motiv auf ein 256er-Raster; `mac` = abgerundetes Quadrat mit Rand (macOS-Stil), sonst randlos (iPhone rundet selbst).
func drawIcon(size px: Int, mac: Bool) -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8, samplesPerPixel: 4,
                               hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let ctx = NSGraphicsContext.current!.cgContext
    let S = CGFloat(px)
    ctx.translateBy(x: 0, y: S); ctx.scaleBy(x: 1, y: -1)          // Ursprung oben links, y nach unten
    let m: CGFloat = mac ? S * 0.1 : 0, side = S - 2 * m
    let tile = CGRect(x: m, y: m, width: side, height: side)
    let tilePath = mac ? CGPath(roundedRect: tile, cornerWidth: side * 0.225, cornerHeight: side * 0.225, transform: nil) : CGPath(rect: tile, transform: nil)
    ctx.addPath(tilePath); ctx.clip()
    let colors = [NSColor(srgbRed: 0x1d/255, green: 0x6f/255, blue: 0xa8/255, alpha: 1).cgColor,
                  NSColor(srgbRed: 0x0b/255, green: 0x3a/255, blue: 0x5c/255, alpha: 1).cgColor,
                  NSColor(srgbRed: 0x06/255, green: 0x20/255, blue: 0x2b/255, alpha: 1).cgColor] as CFArray
    let grad = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB), colors: colors, locations: [0, 0.62, 1])!
    ctx.drawLinearGradient(grad, start: CGPoint(x: 0, y: m), end: CGPoint(x: 0, y: m + side), options: [])
    ctx.translateBy(x: m, y: m); ctx.scaleBy(x: side / 256, y: side / 256)
    ctx.setFillColor(NSColor(white: 1, alpha: 0.13).cgColor)       // Wellen
    for i in 0..<3 { ctx.fill(CGRect(x: 30 + CGFloat(i) * 40, y: 190 + CGFloat(i) * 14, width: 120, height: 4)) }
    ctx.setFillColor(NSColor(srgbRed: 1, green: 0x4a/255, blue: 0x22/255, alpha: 1).cgColor)   // Segel
    ctx.move(to: CGPoint(x: 132, y: 30)); ctx.addQuadCurve(to: CGPoint(x: 186, y: 176), control: CGPoint(x: 198, y: 110))
    ctx.addLine(to: CGPoint(x: 104, y: 176)); ctx.addQuadCurve(to: CGPoint(x: 132, y: 30), control: CGPoint(x: 122, y: 100)); ctx.fillPath()
    ctx.setStrokeColor(NSColor(white: 1, alpha: 0.8).cgColor); ctx.setLineWidth(5)   // Latten
    for y: CGFloat in [70, 105, 140] { ctx.move(to: CGPoint(x: 118, y: y + 6)); ctx.addLine(to: CGPoint(x: 184, y: y)); ctx.strokePath() }
    ctx.setStrokeColor(NSColor(srgbRed: 1, green: 0xd2/255, blue: 0x3f/255, alpha: 1).cgColor); ctx.setLineWidth(7)   // Gabelbaum
    ctx.move(to: CGPoint(x: 108, y: 168)); ctx.addLine(to: CGPoint(x: 150, y: 120)); ctx.strokePath()
    ctx.setFillColor(NSColor.white.cgColor); ctx.fillEllipse(in: CGRect(x: 68, y: 177, width: 128, height: 22))   // Board
    ctx.setFillColor(NSColor(srgbRed: 0xc9/255, green: 0xd3/255, blue: 0xda/255, alpha: 1).cgColor)   // Foil
    ctx.fill(CGRect(x: 128, y: 196, width: 7, height: 30)); ctx.fill(CGRect(x: 104, y: 222, width: 56, height: 6))
    NSGraphicsContext.restoreGraphicsState()
    return rep.representation(using: .png, properties: [:])!
}

var images: [String] = []
try drawIcon(size: 1024, mac: false).write(to: out.appendingPathComponent("ios-1024.png"))
images.append(#"{ "filename" : "ios-1024.png", "idiom" : "universal", "platform" : "ios", "size" : "1024x1024" }"#)
for pt in [16, 32, 128, 256, 512] {
    for scale in [1, 2] {
        let name = "mac-\(pt)@\(scale)x.png"
        try drawIcon(size: pt * scale, mac: true).write(to: out.appendingPathComponent(name))
        images.append(#"{ "filename" : "\#(name)", "idiom" : "mac", "scale" : "\#(scale)x", "size" : "\#(pt)x\#(pt)" }"#)
    }
}
let json = "{\n  \"images\" : [\n    " + images.joined(separator: ",\n    ") + "\n  ],\n  \"info\" : { \"author\" : \"xcode\", \"version\" : 1 }\n}\n"
try json.write(to: out.appendingPathComponent("Contents.json"), atomically: true, encoding: .utf8)
print("App-Symbole geschrieben:", images.count)
