#!/bin/bash
# Shared .zshrc helpers for termvibe install/switch/uninstall

MARKER_START="# >>> termvibe >>>"
MARKER_END="# <<< termvibe <<<"

# Remove the termvibe block from .zshrc
# Returns 0 if a block was removed, 1 if nothing found
termvibe_remove_block() {
    local zshrc="${1:-$HOME/.zshrc}"
    if grep -q "$MARKER_START" "$zshrc" 2>/dev/null; then
        sed -i '' "/$MARKER_START/,/$MARKER_END/d" "$zshrc"
        return 0
    fi
    return 1
}

# Write the termvibe block into .zshrc
# Args: termvibe_dir, theme_name, theme_zsh_path, zshrc_path
termvibe_write_block() {
    local termvibe_dir="$1"
    local theme_name="$2"
    local theme_zsh="$3"
    local zshrc="${4:-$HOME/.zshrc}"

    cat >> "$zshrc" << EOF

$MARKER_START
# Theme: $theme_name
# Installed: $(date '+%Y-%m-%d %H:%M:%S')
# To uninstall: $termvibe_dir/uninstall.sh
export TERMVIBE_DIR="$termvibe_dir"
export TERMVIBE_THEME="$theme_name"
alias termvibe="$termvibe_dir/termvibe.sh"
source "$theme_zsh"
$MARKER_END
EOF
}
