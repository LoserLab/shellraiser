#!/usr/bin/env python3
"""Generate the PINHEAD .terminal profile for macOS Terminal.app"""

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

# ── PINHEAD Color Palette ──
# Horror: dark void, blood red, bone, flesh, rust, ember

colors = {
    # Core
    "BackgroundColor":         (0.059, 0.039, 0.035),  # #0F0A09 - deep void
    "TextColor":               (0.863, 0.824, 0.745),  # #DCD2BE - bone
    "TextBoldColor":           (1.000, 0.078, 0.078),  # #FF1414 - bright red
    "CursorColor":             (0.706, 0.000, 0.000),  # #B40000 - blood
    "SelectionColor":          (0.180, 0.080, 0.060),  # dark blood selection

    # ANSI Normal
    "ANSIBlackColor":          (0.059, 0.039, 0.035),  # #0F0A09
    "ANSIRedColor":            (0.706, 0.000, 0.000),  # #B40000 - blood
    "ANSIGreenColor":          (0.545, 0.271, 0.075),  # #8B4513 - rust
    "ANSIYellowColor":         (1.000, 0.392, 0.118),  # #FF641E - ember
    "ANSIBlueColor":           (0.392, 0.471, 0.588),  # #647896 - steel blue
    "ANSIMagentaColor":        (0.706, 0.000, 0.000),  # #B40000 - blood
    "ANSICyanColor":           (0.784, 0.667, 0.549),  # #C8AA8C - flesh
    "ANSIWhiteColor":          (0.863, 0.824, 0.745),  # #DCD2BE - bone

    # ANSI Bright
    "ANSIBrightBlackColor":    (0.235, 0.196, 0.176),  # #3C322D - dim
    "ANSIBrightRedColor":      (1.000, 0.078, 0.078),  # #FF1414 - bright blood
    "ANSIBrightGreenColor":    (0.690, 0.380, 0.180),  # #B0612E - bright rust
    "ANSIBrightYellowColor":   (1.000, 0.500, 0.200),  # #FF8033 - bright ember
    "ANSIBrightBlueColor":     (0.549, 0.627, 0.745),  # #8CA0BE - bright steel
    "ANSIBrightMagentaColor":  (1.000, 0.200, 0.200),  # #FF3333 - bright blood
    "ANSIBrightCyanColor":     (0.863, 0.745, 0.627),  # #DCBEA0 - bright flesh
    "ANSIBrightWhiteColor":    (0.941, 0.918, 0.878),  # #F0EAE0 - bright bone
}

# ── Build Profile Dict ──

profile = {
    "name": "PINHEAD",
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
    "WindowTitle": "PINHEAD",

    # Title bar
    "ShowRepresentedURLInTitle": False,
    "ShowRepresentedURLPathInTitle": False,
    "ShowActiveProcessInTitle": True,
    "ShowWindowSettingsNameInTitle": False,

    # Text
    "BlinkText": False,

    # Set env var so .zshrc knows which profile opened this window
    "shellVariables": [
        {"name": "SHELLRAISER_PROFILE", "value": "pinhead"},
    ],
}

# Add colors
for key, (r, g, b) in colors.items():
    a = 0.5 if key == "SelectionColor" else 1.0
    profile[key] = archive_color(r, g, b, a)

# ── Write .terminal file ──

output_dir = sys.argv[1] if len(sys.argv) > 1 else "."
output_path = os.path.join(output_dir, "pinhead.terminal")

with open(output_path, "wb") as f:
    plistlib.dump(profile, f, fmt=plistlib.FMT_XML)

print(f"Generated {output_path}")
