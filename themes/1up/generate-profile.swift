import Cocoa
import Foundation

// MARK: - Helpers

func archiveColor(_ r: CGFloat, _ g: CGFloat, _ b: CGFloat, _ a: CGFloat = 1.0) -> Data {
    let color = NSColor(calibratedRed: r, green: g, blue: b, alpha: a)
    return try! NSKeyedArchiver.archivedData(withRootObject: color, requiringSecureCoding: false)
}

func archiveFont(_ name: String, _ size: CGFloat) -> Data {
    let font = NSFont(name: name, size: size)!
    return try! NSKeyedArchiver.archivedData(withRootObject: font, requiringSecureCoding: false)
}

func b64(_ data: Data) -> String {
    return data.base64EncodedString(options: [.lineLength76Characters, .endLineWithLineFeed])
}

// MARK: - 1UP Color Palette

let colorDefs: [(String, CGFloat, CGFloat, CGFloat, CGFloat)] = [
    // Core
    ("BackgroundColor",         0.051, 0.008, 0.031, 1.0),  // #0D0208 - CRT dark
    ("TextColor",               0.200, 1.000, 0.000, 1.0),  // #33FF00 - phosphor green
    ("TextBoldColor",           1.000, 0.882, 0.000, 1.0),  // #FFE100 - arcade gold
    ("CursorColor",             0.200, 1.000, 0.000, 1.0),  // #33FF00
    ("SelectionColor",          0.102, 0.227, 0.039, 0.5),  // dark green selection

    // ANSI Normal
    ("ANSIBlackColor",          0.051, 0.008, 0.031, 1.0),  // #0D0208
    ("ANSIRedColor",            1.000, 0.000, 0.267, 1.0),  // #FF0044
    ("ANSIGreenColor",          0.200, 1.000, 0.000, 1.0),  // #33FF00
    ("ANSIYellowColor",         1.000, 0.882, 0.000, 1.0),  // #FFE100
    ("ANSIBlueColor",           0.000, 0.467, 1.000, 1.0),  // #0077FF
    ("ANSIMagentaColor",        1.000, 0.000, 1.000, 1.0),  // #FF00FF
    ("ANSICyanColor",           0.000, 1.000, 0.800, 1.0),  // #00FFCC
    ("ANSIWhiteColor",          0.667, 0.667, 0.667, 1.0),  // #AAAAAA

    // ANSI Bright
    ("ANSIBrightBlackColor",    0.267, 0.267, 0.267, 1.0),  // #444444
    ("ANSIBrightRedColor",      1.000, 0.200, 0.400, 1.0),  // #FF3366
    ("ANSIBrightGreenColor",    0.400, 1.000, 0.200, 1.0),  // #66FF33
    ("ANSIBrightYellowColor",   1.000, 1.000, 0.400, 1.0),  // #FFFF66
    ("ANSIBrightBlueColor",     0.200, 0.600, 1.000, 1.0),  // #3399FF
    ("ANSIBrightMagentaColor",  1.000, 0.400, 1.000, 1.0),  // #FF66FF
    ("ANSIBrightCyanColor",     0.400, 1.000, 0.800, 1.0),  // #66FFCC
    ("ANSIBrightWhiteColor",    1.000, 1.000, 1.000, 1.0),  // #FFFFFF
]

// MARK: - Build Plist

var entries = ""

// Font
let fontB64 = b64(archiveFont("Monaco", 14))
entries += """
    <key>Font</key>
    <data>
    \(fontB64)
    </data>

"""

// Colors
for (key, r, g, b, a) in colorDefs {
    let colorB64 = b64(archiveColor(r, g, b, a))
    entries += """
    <key>\(key)</key>
    <data>
    \(colorB64)
    </data>

"""
}

let plist = """
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>name</key>
    <string>1UP</string>
    <key>type</key>
    <string>Window Settings</string>
    <key>ProfileCurrentVersion</key>
    <real>2.07</real>
\(entries)\
    <key>FontWidthSpacing</key>
    <real>1.004032258064516</real>
    <key>FontHeightSpacing</key>
    <real>1.0</real>
    <key>FontAntialias</key>
    <true/>
    <key>UseBoldFonts</key>
    <true/>
    <key>BlinkText</key>
    <false/>
    <key>CursorBlink</key>
    <true/>
    <key>CursorType</key>
    <integer>0</integer>
    <key>columnCount</key>
    <integer>100</integer>
    <key>rowCount</key>
    <integer>30</integer>
    <key>ShouldLimitScrollback</key>
    <integer>0</integer>
    <key>ShowRepresentedURLInTitle</key>
    <false/>
    <key>ShowRepresentedURLPathInTitle</key>
    <false/>
    <key>ShowActiveProcessInTitle</key>
    <true/>
    <key>ShowWindowSettingsNameInTitle</key>
    <false/>
    <key>WindowTitle</key>
    <string>1UP</string>
</dict>
</plist>
"""

// Write to file
let outputDir = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "."
let outputPath = "\(outputDir)/1up.terminal"
try! plist.write(toFile: outputPath, atomically: true, encoding: .utf8)
print("Generated \(outputPath)")
