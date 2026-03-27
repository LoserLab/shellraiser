# ╔══════════════════════════════════════════════╗
# ║           PINHEAD — shellraiser              ║
# ╚══════════════════════════════════════════════╝
# Shell theme: prompt, splash screen, aliases, utilities
# Aesthetic: horror, blood red, chains, suffering

# ── Guard: only load once per shell ──
[[ -n "$SHELLRAISER_LOADED" ]] && return
export SHELLRAISER_LOADED=1

# ── Colors ──
_TV_BLOOD=$'\033[38;2;180;0;0m'
_TV_RED=$'\033[38;2;255;20;20m'
_TV_FLESH=$'\033[38;2;200;170;140m'
_TV_BONE=$'\033[38;2;220;210;190m'
_TV_RUST=$'\033[38;2;139;69;19m'
_TV_EMBER=$'\033[38;2;255;100;30m'
_TV_STEEL=$'\033[38;2;100;120;150m'
_TV_COLD=$'\033[38;2;140;160;190m'
_TV_ASH=$'\033[38;2;90;85;80m'
_TV_DIM=$'\033[38;2;60;50;45m'
_TV_VOID=$'\033[38;2;30;20;18m'
_TV_RESET=$'\033[0m'
_TV_BOLD=$'\033[1m'

# ── Splash Screen ──
shellraiser_splash() {
    clear
    echo ""
    echo "${_TV_DIM}  ┌──────────────────────────────────────────────────────┐${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_RED}${_TV_BOLD}██████╗ ██╗███╗   ██╗██╗  ██╗███████╗ █████╗ ██████╗${_TV_RESET} ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_RED}${_TV_BOLD}██╔══██╗██║████╗  ██║██║  ██║██╔════╝██╔══██╗██╔══██╗${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_BLOOD}${_TV_BOLD}██████╔╝██║██╔██╗ ██║███████║█████╗  ███████║██║  ██║${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_BLOOD}${_TV_BOLD}██╔═══╝ ██║██║╚██╗██║██╔══██║██╔══╝  ██╔══██║██║  ██║${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_DIM}${_TV_BOLD}██║     ██║██║ ╚████║██║  ██║███████╗██║  ██║██████╔╝${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_DIM}╚═╝     ╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚═════╝${_TV_RESET} ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}         ${_TV_FLESH}We have such sights to show you.${_TV_RESET}          ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  └──────────────────────────────────────────────────────┘${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶╶${_TV_RESET}"
    echo ""
    echo "  ${_TV_STEEL}SOUL${_TV_RESET}     ${_TV_FLESH}$(whoami)${_TV_RESET}"
    echo "  ${_TV_STEEL}VESSEL${_TV_RESET}   ${_TV_FLESH}$(hostname -s)${_TV_RESET}"
    echo "  ${_TV_STEEL}REALM${_TV_RESET}    ${_TV_COLD}$(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)${_TV_RESET}"
    echo "  ${_TV_STEEL}OPENED${_TV_RESET}   ${_TV_BLOOD}$(date '+%Y.%m.%d // %H:%M:%S')${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}The box. You opened it. We came.${_TV_RESET}"
    echo ""
}

# Show splash on new interactive shell
shellraiser_splash

# ── Prompt ──
# Puzzle box icon. Blood red path. Bone chevron. Dims on failure like the light leaving.
PROMPT='%(?.%F{#B40000}⛧.%F{#3C3228}⛧)%f %F{#FF1414}%~%f %F{#DCD2BE}›%f '
RPROMPT='%F{#647896}%*%f'

# ── Aliases: Horror Commands ──
alias look='ls'
alias examine='ls -la'
alias open_box='open .'
alias descend='tree -L 2 2>/dev/null || find . -maxdepth 2 -type d'
alias wander='cd'
alias resurrect='source ~/.zshrc'
alias flesh='echo "${_TV_RED}▸ VESSEL STATUS${_TV_RESET}"; echo "  ${_TV_STEEL}CPU:${_TV_RESET}    ${_TV_COLD}$(sysctl -n hw.ncpu) cores${_TV_RESET}"; echo "  ${_TV_STEEL}RAM:${_TV_RESET}    ${_TV_COLD}$(( $(sysctl -n hw.memsize) / 1073741824 ))GB${_TV_RESET}"; echo "  ${_TV_STEEL}UPTIME:${_TV_RESET} ${_TV_COLD}$(uptime | sed "s/.*up //" | sed "s/,.*load.*//")"'
alias torment='top'
alias memories='history | tail -20'
alias count='wc -l'
alias bind='git add -A && git commit'
alias bury='git stash'
alias unearth='git stash pop'
alias possess='git checkout'
alias ledger='echo "${_TV_BLOOD}▸ LEDGER${_TV_RESET}"; echo "  ${_TV_STEEL}SOULS:${_TV_RESET}   ${_TV_COLD}$(git rev-list --count HEAD 2>/dev/null || echo 0)${_TV_RESET}"; echo "  ${_TV_STEEL}CHAIN:${_TV_RESET}   ${_TV_COLD}$(git branch --show-current 2>/dev/null || echo none)${_TV_RESET}"; echo "  ${_TV_STEEL}WOUNDS:${_TV_RESET}  ${_TV_COLD}$(git status --short 2>/dev/null | wc -l | tr -d " ") files${_TV_RESET}"'
alias devour='git reset --hard HEAD'
alias credits='echo "${_TV_BLOOD}▸ CREDITS${_TV_RESET}"; echo "  Theme: PINHEAD by heathen"; echo "  ${_TV_DIM}x.com/heathenft${_TV_RESET}"'

# ── Utility Functions ──

# Suffering notification
suffering() {
    echo ""
    echo "  ${_TV_BLOOD}╔════════════════════════════════════╗${_TV_RESET}"
    echo "  ${_TV_BLOOD}║${_TV_RESET}  ${_TV_RED}${_TV_BOLD}⛧ $1${_TV_RESET}"
    echo "  ${_TV_BLOOD}╚════════════════════════════════════╝${_TV_RESET}"
    echo ""
}

# Blood bar visualization (pass a value 0-100)
bloodbar() {
    local val=${1:-50}
    local max=20
    local filled=$(( val * max / 100 ))
    local empty=$(( max - filled ))
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    local color="${_TV_FLESH}"
    [[ $val -lt 50 ]] && color="${_TV_EMBER}"
    [[ $val -lt 25 ]] && color="${_TV_RED}"

    echo "${color}${bar}${_TV_RESET} ${val}%"
}

# Pain census
pain() {
    echo "${_TV_RED}${_TV_BOLD}⛧ PAIN CENSUS${_TV_RESET}"
    local disk_pct=$(df -H / | tail -1 | awk '{print $5}' | tr -d '%')
    local disk_free=$(( 100 - disk_pct ))
    echo "  ${_TV_FLESH}disk${_TV_RESET}       $(bloodbar $disk_free)"

    local mem_pressure=$(memory_pressure 2>/dev/null | grep "percentage" | head -1 | awk '{print $NF}' | tr -d '%')
    if [[ -n "$mem_pressure" ]]; then
        local mem_free=$(( 100 - mem_pressure ))
        echo "  ${_TV_FLESH}memory${_TV_RESET}     $(bloodbar $mem_free)"
    fi

    local battery=$(pmset -g batt 2>/dev/null | grep -o '[0-9]*%' | head -1 | tr -d '%')
    if [[ -n "$battery" ]]; then
        echo "  ${_TV_FLESH}lifeforce${_TV_RESET}  $(bloodbar $battery)"
    fi
}

# Countdown timer
countdown() {
    local seconds=${1:-1500}
    local label=${2:-"RITUAL"}
    echo "${_TV_BLOOD}▸ ${label} BEGINS${_TV_RESET}"
    while [[ $seconds -gt 0 ]]; do
        printf "\r  ${_TV_EMBER}%02d:%02d${_TV_RESET} remaining" $((seconds/60)) $((seconds%60))
        sleep 1
        ((seconds--))
    done
    printf "\r  ${_TV_RED}%02d:%02d${_TV_RESET} ${_TV_BLOOD}COMPLETE${_TV_RESET}          \n" 0 0
    echo "\a"
    suffering "${label} COMPLETE"
}

# The Lament Configuration
lament() {
    echo ""
    echo "          ${_TV_RUST}┌─────────────┐${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER}╲  ╱${_TV_RUST}│${_TV_EMBER}╲  ╱${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER} ╲╱ ${_TV_RUST}│${_TV_EMBER} ╲╱ ${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│──${_TV_BLOOD}◆${_TV_RUST}──│──${_TV_BLOOD}◆${_TV_RUST}──│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER} ╱╲ ${_TV_RUST}│${_TV_EMBER} ╱╲ ${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER}╱  ╲${_TV_RUST}│${_TV_EMBER}╱  ╲${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}├─────────────┤${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER}╲  ╱${_TV_RUST}│${_TV_EMBER}╲  ╱${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER} ╲╱ ${_TV_RUST}│${_TV_EMBER} ╲╱ ${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│──${_TV_BLOOD}◆${_TV_RUST}──│──${_TV_BLOOD}◆${_TV_RUST}──│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER} ╱╲ ${_TV_RUST}│${_TV_EMBER} ╱╲ ${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}│${_TV_EMBER}╱  ╲${_TV_RUST}│${_TV_EMBER}╱  ╲${_TV_RUST}│${_TV_RESET}"
    echo "          ${_TV_RUST}└─────────────┘${_TV_RESET}"
    echo ""
    echo "       ${_TV_DIM}The Lament Configuration${_TV_RESET}"
    echo ""
}

# Chains display (process list)
chains() {
    echo "${_TV_BLOOD}${_TV_BOLD}⛧ CHAINS${_TV_RESET}  ${_TV_STEEL}(bound processes)${_TV_RESET}"
    echo ""
    ps aux --sort=-%mem 2>/dev/null | head -8 || ps aux | sort -k 4 -r | head -8
    echo ""
}

# Help: list all commands
pinheadhelp() {
    echo ""
    echo "  ${_TV_BLOOD}${_TV_BOLD}⛧ COMMANDS${_TV_RESET}"
    echo ""
    echo "  ${_TV_RED}look${_TV_RESET}         list files"
    echo "  ${_TV_RED}examine${_TV_RESET}      list files (detailed)"
    echo "  ${_TV_RED}open_box${_TV_RESET}     open folder in Finder"
    echo "  ${_TV_RED}descend${_TV_RESET}      show directory tree"
    echo "  ${_TV_RED}wander${_TV_RESET}       change directory"
    echo "  ${_TV_RED}resurrect${_TV_RESET}    reload shell config"
    echo ""
    echo "  ${_TV_BLOOD}${_TV_BOLD}⛧ GIT${_TV_RESET}"
    echo ""
    echo "  ${_TV_RED}bind${_TV_RESET}         stage all + commit"
    echo "  ${_TV_RED}bury${_TV_RESET}         git stash"
    echo "  ${_TV_RED}unearth${_TV_RESET}      git stash pop"
    echo "  ${_TV_RED}possess${_TV_RESET}      git checkout"
    echo "  ${_TV_RED}ledger${_TV_RESET}       show repo stats"
    echo "  ${_TV_RED}devour${_TV_RESET}       hard reset to HEAD"
    echo ""
    echo "  ${_TV_BLOOD}${_TV_BOLD}⛧ TOOLS${_TV_RESET}"
    echo ""
    echo "  ${_TV_RED}flesh${_TV_RESET}        system info"
    echo "  ${_TV_RED}pain${_TV_RESET}         disk/memory/battery bars"
    echo "  ${_TV_RED}torment${_TV_RESET}      open top"
    echo "  ${_TV_RED}chains${_TV_RESET}       top processes by memory"
    echo "  ${_TV_RED}lament${_TV_RESET}       the puzzle box"
    echo "  ${_TV_RED}memories${_TV_RESET}     recent command history"
    echo "  ${_TV_RED}countdown${_TV_RESET}    timer e.g. countdown 300"
    echo "  ${_TV_RED}suffering${_TV_RESET}    show popup e.g. suffering 'IT IS DONE'"
    echo "  ${_TV_RED}credits${_TV_RESET}      about this theme"
    echo "  ${_TV_RED}pinheadhelp${_TV_RESET}  this screen"
    echo ""
}
