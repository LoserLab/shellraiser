#!/usr/bin/env python3
"""Generate the 1UP .terminal profile for macOS Terminal.app"""

import sys
import os
import base64
import plistlib

import AppKit
import Foundation

def archive_color(r, g, b, a=1.0):
    """Create NSKeyedArchiver data for an NSColor."""
    color = AppKit.NSColor.colorWithCalibratedRed_green_blue_alpha_(r, g, b, a)
    data = Foundation.NSKeyedArchiver.archivedDataWithRootObject_(color)
    return bytes(data)

def archive_font(name, size):
    """Create NSKeyedArchiver data for an NSFont."""
    font = AppKit.NSFont.fontWithName_size_(name, size)
    data = Foundation.NSKeyedArchiver.archivedDataWithRootObject_(font)
    return bytes(data)

# ── 1UP Color Palette ──

colors = {
    # Core
    "BackgroundColor":         (0.051, 0.008, 0.031),  # #0D0208 - CRT dark
    "TextColor":               (0.200, 1.000, 0.000),  # #33FF00 - phosphor green
    "TextBoldColor":           (1.000, 0.882, 0.000),  # #FFE100 - arcade gold
    "CursorColor":             (0.200, 1.000, 0.000),  # #33FF00
    "SelectionColor":          (0.102, 0.227, 0.039),  # dark green selection

    # ANSI Normal
    "ANSIBlackColor":          (0.051, 0.008, 0.031),  # #0D0208
    "ANSIRedColor":            (1.000, 0.000, 0.267),  # #FF0044
    "ANSIGreenColor":          (0.200, 1.000, 0.000),  # #33FF00
    "ANSIYellowColor":         (1.000, 0.882, 0.000),  # #FFE100
    "ANSIBlueColor":           (0.000, 0.467, 1.000),  # #0077FF
    "ANSIMagentaColor":        (1.000, 0.000, 1.000),  # #FF00FF
    "ANSICyanColor":           (0.000, 1.000, 0.800),  # #00FFCC
    "ANSIWhiteColor":          (0.667, 0.667, 0.667),  # #AAAAAA

    # ANSI Bright
    "ANSIBrightBlackColor":    (0.267, 0.267, 0.267),  # #444444
    "ANSIBrightRedColor":      (1.000, 0.200, 0.400),  # #FF3366
    "ANSIBrightGreenColor":    (0.400, 1.000, 0.200),  # #66FF33
    "ANSIBrightYellowColor":   (1.000, 1.000, 0.400),  # #FFFF66
    "ANSIBrightBlueColor":     (0.200, 0.600, 1.000),  # #3399FF
    "ANSIBrightMagentaColor":  (1.000, 0.400, 1.000),  # #FF66FF
    "ANSIBrightCyanColor":     (0.400, 1.000, 0.800),  # #66FFCC
    "ANSIBrightWhiteColor":    (1.000, 1.000, 1.000),  # #FFFFFF
}

# ── Build Profile Dict ──

profile = {
    "name": "1UP",
    "type": "Window Settings",
    "ProfileCurrentVersion": 2.07,

    # Font
    "Font": archive_font("Monaco", 14),
    "FontWidthSpacing": 1.004032258064516,
    "FontHeightSpacing": 1.0,
    "FontAntialias": True,
    "UseBoldFonts": True,

    # Cursor
    "CursorBlink": True,
    "CursorType": 0,  # block cursor

    # Window
    "columnCount": 100,
    "rowCount": 30,
    "ShouldLimitScrollback": 0,
    "WindowTitle": "1UP",

    # Title bar
    "ShowRepresentedURLInTitle": False,
    "ShowRepresentedURLPathInTitle": False,
    "ShowActiveProcessInTitle": True,
    "ShowWindowSettingsNameInTitle": False,

    # Text
    "BlinkText": False,

    # Set env var so .zshrc knows which profile opened this window
    "shellVariables": [
        {"name": "SHELLRAISER_PROFILE", "value": "1up"},
    ],
}

# Add colors
for key, (r, g, b) in colors.items():
    a = 0.5 if key == "SelectionColor" else 1.0
    profile[key] = archive_color(r, g, b, a)

# ── Write .terminal file ──

output_dir = sys.argv[1] if len(sys.argv) > 1 else "."
output_path = os.path.join(output_dir, "1up.terminal")

with open(output_path, "wb") as f:
    plistlib.dump(profile, f, fmt=plistlib.FMT_XML)

print(f"Generated {output_path}")
