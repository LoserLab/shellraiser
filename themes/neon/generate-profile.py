#!/usr/bin/env python3
"""Generate the NEON .terminal profile for macOS Terminal.app"""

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

# ── NEON Color Palette ──
# Cyberpunk, dark blue base, neon cyan/pink accents

colors = {
    # Core
    "BackgroundColor":         (0.024, 0.039, 0.078),  # #060A14 - deep dark blue
    "TextColor":               (0.784, 0.839, 0.898),  # #C8D6E5 - soft white
    "TextBoldColor":           (0.000, 1.000, 0.996),  # #00FFFE - neon cyan
    "CursorColor":             (0.000, 1.000, 0.996),  # #00FFFE - neon cyan
    "SelectionColor":          (0.047, 0.098, 0.157),  # dark blue selection

    # ANSI Normal
    "ANSIBlackColor":          (0.024, 0.039, 0.078),  # #060A14
    "ANSIRedColor":            (1.000, 0.180, 0.592),  # #FF2E97 - neon pink
    "ANSIGreenColor":          (0.000, 1.000, 0.533),  # #00FF88 - neon green
    "ANSIYellowColor":         (0.988, 0.933, 0.035),  # #FCEE09 - neon yellow
    "ANSIBlueColor":           (0.000, 0.667, 1.000),  # #00AAFF - bright blue
    "ANSIMagentaColor":        (1.000, 0.180, 0.592),  # #FF2E97 - neon pink
    "ANSICyanColor":           (0.000, 1.000, 0.996),  # #00FFFE - neon cyan
    "ANSIWhiteColor":          (0.784, 0.839, 0.898),  # #C8D6E5

    # ANSI Bright
    "ANSIBrightBlackColor":    (0.118, 0.227, 0.373),  # #1E3A5F - dim blue
    "ANSIBrightRedColor":      (1.000, 0.333, 0.667),  # #FF55AA - bright pink
    "ANSIBrightGreenColor":    (0.200, 1.000, 0.600),  # #33FF99 - bright green
    "ANSIBrightYellowColor":   (1.000, 0.961, 0.400),  # #FFF566 - bright yellow
    "ANSIBrightBlueColor":     (0.200, 0.733, 1.000),  # #33BBFF - bright blue
    "ANSIBrightMagentaColor":  (1.000, 0.400, 0.733),  # #FF66BB - bright magenta
    "ANSIBrightCyanColor":     (0.400, 1.000, 1.000),  # #66FFFF - bright cyan
    "ANSIBrightWhiteColor":    (0.918, 0.941, 0.965),  # #EAF0F6 - bright white
}

# ── Build Profile Dict ──

profile = {
    "name": "NEON",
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
    "WindowTitle": "NEON",

    # Title bar
    "ShowRepresentedURLInTitle": False,
    "ShowRepresentedURLPathInTitle": False,
    "ShowActiveProcessInTitle": True,
    "ShowWindowSettingsNameInTitle": False,

    # Text
    "BlinkText": False,

    # Set env var so .zshrc knows which profile opened this window
    "shellVariables": [
        {"name": "SHELLRAISER_PROFILE", "value": "neon"},
    ],
}

# Add colors
for key, (r, g, b) in colors.items():
    a = 0.5 if key == "SelectionColor" else 1.0
    profile[key] = archive_color(r, g, b, a)

# ── Write .terminal file ──

output_dir = sys.argv[1] if len(sys.argv) > 1 else "."
output_path = os.path.join(output_dir, "neon.terminal")

with open(output_path, "wb") as f:
    plistlib.dump(profile, f, fmt=plistlib.FMT_XML)

print(f"Generated {output_path}")
