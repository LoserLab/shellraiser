#!/bin/bash
# ╔══════════════════════════════════════════════╗
# ║          shellraiser uninstaller             ║
# ╚══════════════════════════════════════════════╝

set -e

SR_DIR="$(cd "$(dirname "$0")" && pwd)"
BACKUP_DIR="$SR_DIR/.backups"
ZSHRC="$HOME/.zshrc"

G=$'\033[38;2;51;255;0m'
Y=$'\033[38;2;255;225;0m'
R=$'\033[38;2;255;0;68m'
D=$'\033[38;2;68;68;68m'
X=$'\033[0m'

step() { echo "  ${G}▸${X} $1"; }
ok()   { echo "  ${G}  ✓${X} ${D}$1${X}"; }

# Detect current theme
CURRENT_THEME=$(grep 'SHELLRAISER_THEME=' "$ZSHRC" 2>/dev/null | head -1 | sed 's/.*SHELLRAISER_THEME="//' | sed 's/".*//' || echo "unknown")

echo ""
echo "  ${Y}UNINSTALLING SHELLRAISER${X}  ${D}(theme: ${CURRENT_THEME})${X}"
echo ""

# ── Remove shellraiser block from .zshrc ──
step "Removing theme from .zshrc..."
source "$SR_DIR/lib/zshrc.sh"

if shellraiser_remove_block "$ZSHRC"; then
    ok "Removed shellraiser config"
else
    ok "No shellraiser config found in .zshrc"
fi

# ── Restore Terminal.app profile ──
step "Restoring Terminal.app profile..."

# Find most recent backup
LATEST_BACKUP=$(ls -td "$BACKUP_DIR"/*/ 2>/dev/null | head -1)

if [[ -n "$LATEST_BACKUP" && -f "$LATEST_BACKUP/terminal-profile-name.txt" ]]; then
    ORIGINAL_PROFILE=$(cat "$LATEST_BACKUP/terminal-profile-name.txt")
    defaults write com.apple.Terminal "Default Window Settings" -string "$ORIGINAL_PROFILE"
    defaults write com.apple.Terminal "Startup Window Settings" -string "$ORIGINAL_PROFILE"
    ok "Restored default profile: $ORIGINAL_PROFILE"
else
    defaults write com.apple.Terminal "Default Window Settings" -string "Basic"
    defaults write com.apple.Terminal "Startup Window Settings" -string "Basic"
    ok "Reset to Basic profile"
fi

PROFILE_NAME=$(echo "$CURRENT_THEME" | tr '[:lower:]' '[:upper:]')

echo ""
echo "  ${D}Uninstalled. Close and reopen Terminal to see changes.${X}"
echo "  ${D}The '${PROFILE_NAME}' profile still exists in Terminal > Settings${X}"
echo "  ${D}if you want to delete it manually.${X}"
echo ""
