#!/bin/bash
# Shared .zshrc helpers for shellraiser install/switch/uninstall

MARKER_START="# >>> shellraiser >>>"
MARKER_END="# <<< shellraiser <<<"

# Remove the shellraiser block from .zshrc
# Returns 0 if a block was removed, 1 if nothing found
shellraiser_remove_block() {
    local zshrc="${1:-$HOME/.zshrc}"
    if grep -q "$MARKER_START" "$zshrc" 2>/dev/null; then
        sed -i '' "/$MARKER_START/,/$MARKER_END/d" "$zshrc"
        return 0
    fi
    return 1
}

# Write the shellraiser block into .zshrc
# Args: shellraiser_dir, theme_name, theme_zsh_path, zshrc_path
shellraiser_write_block() {
    local sr_dir="$1"
    local theme_name="$2"
    local theme_zsh="$3"
    local zshrc="${4:-$HOME/.zshrc}"

    cat >> "$zshrc" << EOF

$MARKER_START
# Theme: $theme_name
# Installed: $(date '+%Y-%m-%d %H:%M:%S')
# To uninstall: $sr_dir/uninstall.sh
export SHELLRAISER_DIR="$sr_dir"
export SHELLRAISER_THEME="$theme_name"
alias shellraiser="$sr_dir/shellraiser.sh"
source "$theme_zsh"
$MARKER_END
EOF
}
