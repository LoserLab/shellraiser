#!/usr/bin/env python3
"""Generate the SHIBUYA .terminal profile for macOS Terminal.app"""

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

# ── SHIBUYA Color Palette ──
# Vaporwave: deep purple base, pink/cyan/lilac accents

colors = {
    # Core
    "BackgroundColor":         (0.047, 0.024, 0.094),  # #0C0618 - deep purple
    "TextColor":               (0.769, 0.710, 0.847),  # #C4B5D8 - soft lilac white
    "TextBoldColor":           (1.000, 0.443, 0.808),  # #FF71CE - hot pink
    "CursorColor":             (1.000, 0.443, 0.808),  # #FF71CE - hot pink
    "SelectionColor":          (0.102, 0.059, 0.188),  # dark purple selection

    # ANSI Normal
    "ANSIBlackColor":          (0.047, 0.024, 0.094),  # #0C0618
    "ANSIRedColor":            (1.000, 0.420, 0.420),  # #FF6B6B - sunset red
    "ANSIGreenColor":          (0.020, 1.000, 0.631),  # #05FFA1 - mint
    "ANSIYellowColor":         (0.996, 0.792, 0.341),  # #FECA57 - sunset gold
    "ANSIBlueColor":           (0.004, 0.804, 0.996),  # #01CDFE - cyan
    "ANSIMagentaColor":        (0.718, 0.404, 1.000),  # #B767FF - lilac
    "ANSICyanColor":           (0.004, 0.804, 0.996),  # #01CDFE - cyan
    "ANSIWhiteColor":          (0.769, 0.710, 0.847),  # #C4B5D8

    # ANSI Bright
    "ANSIBrightBlackColor":    (0.239, 0.165, 0.361),  # #3D2A5C - dim purple
    "ANSIBrightRedColor":      (1.000, 0.533, 0.533),  # #FF8888 - bright red
    "ANSIBrightGreenColor":    (0.200, 1.000, 0.733),  # #33FFBB - bright mint
    "ANSIBrightYellowColor":   (1.000, 0.867, 0.533),  # #FFDD88 - bright gold
    "ANSIBrightBlueColor":     (0.200, 0.867, 1.000),  # #33DDFF - bright cyan
    "ANSIBrightMagentaColor":  (1.000, 0.533, 0.867),  # #FF88DD - bright pink
    "ANSIBrightCyanColor":     (0.400, 0.933, 1.000),  # #66EEFF - bright cyan
    "ANSIBrightWhiteColor":    (0.910, 0.855, 0.961),  # #E8DAF5 - bright lilac
}

# ── Build Profile Dict ──

profile = {
    "name": "SHIBUYA",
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
    "WindowTitle": "SHIBUYA",

    # Title bar
    "ShowRepresentedURLInTitle": False,
    "ShowRepresentedURLPathInTitle": False,
    "ShowActiveProcessInTitle": True,
    "ShowWindowSettingsNameInTitle": False,

    # Text
    "BlinkText": False,

    # Set env var so .zshrc knows which profile opened this window
    "shellVariables": [
        {"name": "SHELLRAISER_PROFILE", "value": "shibuya"},
    ],
}

# Add colors
for key, (r, g, b) in colors.items():
    a = 0.5 if key == "SelectionColor" else 1.0
    profile[key] = archive_color(r, g, b, a)

# ── Write .terminal file ──

output_dir = sys.argv[1] if len(sys.argv) > 1 else "."
output_path = os.path.join(output_dir, "shibuya.terminal")

with open(output_path, "wb") as f:
    plistlib.dump(profile, f, fmt=plistlib.FMT_XML)

print(f"Generated {output_path}")
