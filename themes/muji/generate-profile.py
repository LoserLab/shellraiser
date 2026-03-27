#!/usr/bin/env python3
"""Generate the MUJI .terminal profile for macOS Terminal.app"""

import sys
import os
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

# ── MUJI Color Palette ──
# Warm, minimal, paper-like

colors = {
    # Core
    "BackgroundColor":         (0.102, 0.078, 0.071),  # #1A1412 - warm dark
    "TextColor":               (0.910, 0.863, 0.784),  # #E8DCC8 - cream
    "TextBoldColor":           (0.831, 0.647, 0.455),  # #D4A574 - gold
    "CursorColor":             (0.910, 0.863, 0.784),  # #E8DCC8 - cream
    "SelectionColor":          (0.165, 0.125, 0.094),  # warm dark selection

    # ANSI Normal
    "ANSIBlackColor":          (0.102, 0.078, 0.071),  # #1A1412
    "ANSIRedColor":            (0.831, 0.522, 0.420),  # #D4856B - rose
    "ANSIGreenColor":          (0.545, 0.659, 0.533),  # #8BA888 - sage
    "ANSIYellowColor":         (0.831, 0.647, 0.455),  # #D4A574 - gold
    "ANSIBlueColor":           (0.608, 0.557, 0.769),  # #9B8EC4 - lavender
    "ANSIMagentaColor":        (0.749, 0.545, 0.502),  # #BF8B80 - dusty rose
    "ANSICyanColor":           (0.545, 0.659, 0.533),  # #8BA888 - sage
    "ANSIWhiteColor":          (0.910, 0.863, 0.784),  # #E8DCC8 - cream

    # ANSI Bright
    "ANSIBrightBlackColor":    (0.392, 0.353, 0.306),  # #645A4E - dim
    "ANSIBrightRedColor":      (0.882, 0.600, 0.502),  # #E19980 - bright rose
    "ANSIBrightGreenColor":    (0.631, 0.745, 0.616),  # #A1BE9D - bright sage
    "ANSIBrightYellowColor":   (0.910, 0.745, 0.545),  # #E8BE8B - bright gold
    "ANSIBrightBlueColor":     (0.698, 0.647, 0.843),  # #B2A5D7 - bright lav
    "ANSIBrightMagentaColor":  (0.831, 0.631, 0.584),  # #D4A195 - bright dusty
    "ANSIBrightCyanColor":     (0.631, 0.745, 0.616),  # #A1BE9D - bright sage
    "ANSIBrightWhiteColor":    (0.961, 0.929, 0.878),  # #F5EDE0 - bright cream
}

# ── Build Profile Dict ──

profile = {
    "name": "MUJI",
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
    "CursorType": 1,  # vertical bar

    # Window
    "columnCount": 100,
    "rowCount": 30,
    "ShouldLimitScrollback": 0,
    "WindowTitle": "MUJI",

    # Title bar
    "ShowRepresentedURLInTitle": False,
    "ShowRepresentedURLPathInTitle": False,
    "ShowActiveProcessInTitle": True,
    "ShowWindowSettingsNameInTitle": False,

    # Text
    "BlinkText": False,

    # Set env var so .zshrc knows which profile opened this window
    "shellVariables": [
        {"name": "SHELLRAISER_PROFILE", "value": "muji"},
    ],
}

# Add colors
for key, (r, g, b) in colors.items():
    a = 0.5 if key == "SelectionColor" else 1.0
    profile[key] = archive_color(r, g, b, a)

# ── Write .terminal file ──

output_dir = sys.argv[1] if len(sys.argv) > 1 else "."
output_path = os.path.join(output_dir, "muji.terminal")

with open(output_path, "wb") as f:
    plistlib.dump(profile, f, fmt=plistlib.FMT_XML)

print(f"Generated {output_path}")
