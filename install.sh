#!/bin/bash
# ╔══════════════════════════════════════════════╗
# ║           shellraiser installer              ║
# ╚══════════════════════════════════════════════╝
# Usage: ./install.sh [theme-name]
# Example: ./install.sh 1up
# Available themes: 1up, muji, neon, pinhead, shibuya

set -e

SR_DIR="$(cd "$(dirname "$0")" && pwd)"
THEME_NAME="${1:-}"
THEME_DIR="$SR_DIR/themes/$THEME_NAME"
BACKUP_DIR="$SR_DIR/.backups/$(date +%Y%m%d_%H%M%S)"
ZSHRC="$HOME/.zshrc"

# ── Colors ──
G=$'\033[38;2;51;255;0m'
Y=$'\033[38;2;255;225;0m'
R=$'\033[38;2;255;0;68m'
D=$'\033[38;2;68;68;68m'
C=$'\033[38;2;0;255;204m'
P=$'\033[38;2;255;113;206m'
B=$'\033[1m'
X=$'\033[0m'

# ── Helpers ──
step() { echo "  ${G}▸${X} $1"; }
ok()   { echo "  ${G}  ✓${X} ${D}$1${X}"; }
fail() { echo "  ${R}  ✗ $1${X}"; exit 1; }

# ── Theme Selection ──
if [[ -z "$THEME_NAME" ]]; then
    echo ""
    echo "  ${D}▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄${X}"
    echo "  ${D}█${G}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${D}█${X}"
    echo "  ${D}█${G}░${X}  ${Y}${B}s h e l l r a i s e r${X}  ${D}//  pick a theme${X}  ${G}░${D}█${X}"
    echo "  ${D}█${G}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${D}█${X}"
    echo "  ${D}▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀${X}"
    echo ""
    echo "  ${G}${B}1)${X}  ${Y}1UP${X}       ${D}retro arcade  //  phosphor green, CRT dark${X}"
    echo "  ${G}${B}2)${X}  ${Y}MUJI${X}      ${D}minimalist    //  warm cream, paper texture${X}"
    echo "  ${G}${B}3)${X}  ${C}NEON${X}      ${D}cyberpunk     //  cyan + pink, matrix rain${X}"
    echo "  ${G}${B}4)${X}  ${P}SHIBUYA${X}   ${D}vaporwave     //  sunset gradients, dreamy${X}"
    echo "  ${G}${B}5)${X}  ${R}PINHEAD${X}   ${D}horror        //  blood red, chains, suffering${X}"
    echo ""
    printf "  ${Y}▸${X} Enter number or name: "
    read -r choice

    case "$choice" in
        1|1up|1UP)       THEME_NAME="1up" ;;
        2|muji|MUJI)     THEME_NAME="muji" ;;
        3|neon|NEON)     THEME_NAME="neon" ;;
        4|shibuya|SHIBUYA) THEME_NAME="shibuya" ;;
        5|pinhead|PINHEAD) THEME_NAME="pinhead" ;;
        *)
            # Try it as a direct theme name
            if [[ -d "$SR_DIR/themes/$choice" ]]; then
                THEME_NAME="$choice"
            else
                fail "Unknown theme: $choice"
            fi
            ;;
    esac

    THEME_DIR="$SR_DIR/themes/$THEME_NAME"
fi

# ── Profile name (uppercase) ──
PROFILE_NAME=$(echo "$THEME_NAME" | tr '[:lower:]' '[:upper:]')

# ── Header ──
echo ""
echo "  ${D}▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄${X}"
echo "  ${D}█${G}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${D}█${X}"
echo "  ${D}█${G}░${X}  ${Y}${B}s h e l l r a i s e r${X}  ${D}//  installing: ${Y}${THEME_NAME}${X}  ${G}░${D}█${X}"
echo "  ${D}█${G}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${D}█${X}"
echo "  ${D}▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀${X}"
echo ""

# ── Validate ──
[[ -d "$THEME_DIR" ]] || fail "Theme '$THEME_NAME' not found at $THEME_DIR"

# ── Step 1: Generate Terminal.app profile ──
step "Generating Terminal.app profile..."

PROFILE_FILE="$THEME_DIR/${THEME_NAME}.terminal"

if [[ -f "$PROFILE_FILE" ]]; then
    ok "Profile ready"
elif [[ -f "$THEME_DIR/generate-profile.py" ]]; then
    if ! command -v python3 &>/dev/null; then
        fail "python3 not found. Install Xcode Command Line Tools: xcode-select --install"
    elif ! python3 -c "import AppKit" &>/dev/null; then
        fail "PyObjC not available. This ships with macOS system Python. Try: xcode-select --install"
    else
        python3 "$THEME_DIR/generate-profile.py" "$THEME_DIR"
        ok "Profile generated"
    fi
else
    fail "No profile or generator found for '$THEME_NAME'"
fi

# Generate any missing profiles for other themes (for Shell > New Window menu)
for theme_entry in "$SR_DIR"/themes/*/; do
    local_name=$(basename "$theme_entry")
    local_profile="$theme_entry/${local_name}.terminal"
    if [[ ! -f "$local_profile" ]] && [[ -f "$theme_entry/generate-profile.py" ]]; then
        python3 "$theme_entry/generate-profile.py" "$theme_entry" 2>/dev/null || true
    fi
done

# ── Step 2: Backup existing config ──
step "Backing up current config..."

mkdir -p "$BACKUP_DIR"

if [[ -f "$ZSHRC" ]]; then
    cp "$ZSHRC" "$BACKUP_DIR/.zshrc"
    ok "Backed up .zshrc"
else
    touch "$ZSHRC"
    ok "Created new .zshrc"
fi

# Save current Terminal.app default profile name
CURRENT_PROFILE=$(defaults read com.apple.Terminal "Default Window Settings" 2>/dev/null || echo "Basic")
echo "$CURRENT_PROFILE" > "$BACKUP_DIR/terminal-profile-name.txt"
ok "Saved current profile: $CURRENT_PROFILE"

# ── Step 3: Import ALL Terminal.app profiles ──
step "Importing Terminal.app profiles..."

# Import all theme profiles so they appear in Shell > New Window
for theme_entry in "$SR_DIR"/themes/*/; do
    local_name=$(basename "$theme_entry")
    local_profile="$theme_entry/${local_name}.terminal"
    if [[ -f "$local_profile" ]]; then
        open "$local_profile"
        sleep 0.5
    fi
done
ok "All themes available in Shell > New Window"

# Set chosen theme as default
sleep 0.5
defaults write com.apple.Terminal "Default Window Settings" -string "$PROFILE_NAME"
defaults write com.apple.Terminal "Startup Window Settings" -string "$PROFILE_NAME"
ok "Set '$PROFILE_NAME' as default profile"

# ── Step 4: Install shell theme ──
step "Installing shell theme..."

THEME_ZSH="$THEME_DIR/theme.zsh"
source "$SR_DIR/lib/zshrc.sh"

# Remove any existing shellraiser block
if shellraiser_remove_block "$ZSHRC"; then
    ok "Removed previous shellraiser config"
fi

# Append theme sourcing
shellraiser_write_block "$SR_DIR" "$THEME_NAME" "$THEME_ZSH" "$ZSHRC"
ok "Added theme to .zshrc"

# ── Determine help command name ──
case "$THEME_NAME" in
    1up)     HELP_CMD="gamehelp" ;;
    muji)    HELP_CMD="mujihelp" ;;
    neon)    HELP_CMD="neonhelp" ;;
    shibuya) HELP_CMD="shibuyahelp" ;;
    pinhead) HELP_CMD="pinheadhelp" ;;
    *)       HELP_CMD="help" ;;
esac

# ── Done ──
echo ""
echo "  ${Y}${B}★ INSTALLED ★${X}"
echo ""
echo "  ${D}Close and reopen Terminal to start.${X}"
echo "  ${D}Or run: ${G}source ~/.zshrc${D} to load now.${X}"
echo ""
echo "  ${D}Type ${G}${HELP_CMD}${D} for a list of commands.${X}"
echo "  ${D}Type ${G}$SR_DIR/uninstall.sh${D} to revert.${X}"
echo ""
