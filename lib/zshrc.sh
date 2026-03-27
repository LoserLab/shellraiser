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
#
# The block auto-detects which Terminal.app profile is active via
# SHELLRAISER_PROFILE env var (set per-profile). If the profile matches
# a theme, that theme is sourced instead of the default. This means
# Shell > New Window > NEON gives you full NEON even if your default is PINHEAD.
shellraiser_write_block() {
    local sr_dir="$1"
    local theme_name="$2"
    local theme_zsh="$3"
    local zshrc="${4:-$HOME/.zshrc}"

    # We need some vars expanded now (paths) and some escaped (runtime detection)
    cat >> "$zshrc" << EOF

$MARKER_START
# Default theme: $theme_name
# Installed: $(date '+%Y-%m-%d %H:%M:%S')
# To uninstall: $sr_dir/uninstall.sh
export SHELLRAISER_DIR="$sr_dir"
export SHELLRAISER_THEME="$theme_name"
alias shellraiser="$sr_dir/shellraiser.sh"
# Auto-detect Terminal.app profile for Shell > New Window switching
_sr_active="\${SHELLRAISER_PROFILE:-$theme_name}"
_sr_file="$sr_dir/themes/\${_sr_active}/theme.zsh"
[[ -f "\$_sr_file" ]] && source "\$_sr_file" || source "$theme_zsh"
unset _sr_active _sr_file
$MARKER_END
EOF
}
