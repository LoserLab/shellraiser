# ╔══════════════════════════════════════════════╗
# ║             MUJI — shellraiser                 ║
# ╚══════════════════════════════════════════════╝
# Shell theme: prompt, splash screen, aliases, utilities
# Aesthetic: minimalist, warm, calm — like a quiet morning

# ── Guard: only load once per shell ──
[[ -n "$SHELLRAISER_LOADED" ]] && return
export SHELLRAISER_LOADED=1

# ── Colors ──
_TV_CREAM=$'\033[38;2;232;220;200m'
_TV_ROSE=$'\033[38;2;212;133;107m'
_TV_SAGE=$'\033[38;2;139;168;136m'
_TV_LAV=$'\033[38;2;155;142;196m'
_TV_GOLD=$'\033[38;2;212;165;116m'
_TV_DIM=$'\033[38;2;100;90;78m'
_TV_RESET=$'\033[0m'
_TV_BOLD=$'\033[1m'
_TV_ITALIC=$'\033[3m'

# ── Splash Screen ──
shellraiser_splash() {
    clear
    echo ""
    echo ""
    echo "${_TV_DIM}                     ( (${_TV_RESET}"
    echo "${_TV_DIM}                      ) )${_TV_RESET}"
    echo "${_TV_GOLD}                   .─────.${_TV_RESET}"
    echo "${_TV_GOLD}                   │     │${_TV_DIM})${_TV_RESET}"
    echo "${_TV_GOLD}                   │     │${_TV_RESET}"
    echo "${_TV_GOLD}                   ╰─────╯${_TV_RESET}"
    echo "${_TV_GOLD}                  ▔▔▔▔▔▔▔▔▔${_TV_RESET}"
    echo ""
    echo "${_TV_CREAM}${_TV_BOLD}                ┏┳┓ ╻ ╻  ┏┓╻ ╻${_TV_RESET}"
    echo "${_TV_CREAM}${_TV_BOLD}                ┃┃┃ ┃ ┃  ┃┃┃ ┃${_TV_RESET}"
    echo "${_TV_CREAM}${_TV_BOLD}                ╹ ╹ ┗━┛ ╺┛╹ ╹${_TV_RESET}"
    echo ""
    echo "     ${_TV_DIM}${_TV_ITALIC}     good morning. take it slow today.${_TV_RESET}"
    echo ""
    echo "   ${_TV_DIM}  ┌─────────────────────────────────────┐${_TV_RESET}"
    echo "   ${_TV_DIM}  │${_TV_RESET} ${_TV_LAV}☁${_TV_RESET}  ${_TV_DIM}$(date '+%a %d %b %Y')${_TV_RESET}        ${_TV_SAGE}$(whoami)@$(hostname -s)${_TV_RESET} ${_TV_DIM}│${_TV_RESET}"
    echo "   ${_TV_DIM}  │${_TV_RESET} ${_TV_ROSE}♫${_TV_RESET}  ${_TV_DIM}${_TV_ITALIC}$(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)${_TV_RESET}              ${_TV_DIM}│${_TV_RESET}"
    echo "   ${_TV_DIM}  └─────────────────────────────────────┘${_TV_RESET}"
    echo ""
}

# Show splash on new interactive shell
shellraiser_splash

# ── Prompt ──
# Cloud icon, path, sage chevron. Rose cloud on failure.
PROMPT='%(?.%F{#E8DCC8}☁.%F{#D4856B}☁)%f %F{#E8DCC8}%~%f %F{#8BA888}›%f '
RPROMPT='%F{#645A4E}%*%f'

# ── Aliases: Calm Commands ──
alias look='ls'
alias browse='ls -la'
alias gather='open .'
alias layout='tree -L 2 2>/dev/null || find . -maxdepth 2 -type d'
alias go='cd'
alias refresh='source ~/.zshrc'
alias sip='echo "${_TV_GOLD}▸ system${_TV_RESET}"; echo "  cpu:    $(sysctl -n hw.ncpu) cores"; echo "  ram:    $(( $(sysctl -n hw.memsize) / 1073741824 ))GB"; echo "  uptime: $(uptime | sed "s/.*up //" | sed "s/,.*load.*//")"'
alias focus='top'
alias recall='history | tail -20'
alias tally='wc -l'
alias save='git add -A && git commit'
alias stash='git stash'
alias unstash='git stash pop'
alias branch='git checkout'
alias status='echo "${_TV_GOLD}▸ project${_TV_RESET}"; echo "  commits: $(git rev-list --count HEAD 2>/dev/null || echo 0)"; echo "  branch:  $(git branch --show-current 2>/dev/null || echo none)"; echo "  changes: $(git status --short 2>/dev/null | wc -l | tr -d " ") files"'
alias undo='git reset --soft HEAD~1'
alias about='echo "${_TV_GOLD}▸ about${_TV_RESET}"; echo "  Theme: muji by heathen"; echo "  ${_TV_DIM}x.com/heathenft${_TV_RESET}"'

# ── Utility Functions ──

# Gentle notification
notice() {
    echo ""
    echo "  ${_TV_SAGE}┌────────────────────────────────────┐${_TV_RESET}"
    echo "  ${_TV_SAGE}│${_TV_RESET}  ${_TV_CREAM}✎ $1${_TV_RESET}"
    echo "  ${_TV_SAGE}└────────────────────────────────────┘${_TV_RESET}"
    echo ""
}

# Soft bar visualization (pass a value 0-100)
softbar() {
    local val=${1:-50}
    local max=20
    local filled=$(( val * max / 100 ))
    local empty=$(( max - filled ))
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    local color="${_TV_SAGE}"
    [[ $val -lt 50 ]] && color="${_TV_GOLD}"
    [[ $val -lt 25 ]] && color="${_TV_ROSE}"

    echo "${color}${bar}${_TV_RESET} ${val}%"
}

# Wellness check
wellness() {
    echo "${_TV_GOLD}▸ wellness check${_TV_RESET}"
    local disk_pct=$(df -H / | tail -1 | awk '{print $5}' | tr -d '%')
    local disk_free=$(( 100 - disk_pct ))
    echo "  disk free: $(softbar $disk_free)"

    local mem_pressure=$(memory_pressure 2>/dev/null | grep "percentage" | head -1 | awk '{print $NF}' | tr -d '%')
    if [[ -n "$mem_pressure" ]]; then
        local mem_free=$(( 100 - mem_pressure ))
        echo "  memory:    $(softbar $mem_free)"
    fi

    local battery=$(pmset -g batt 2>/dev/null | grep -o '[0-9]*%' | head -1 | tr -d '%')
    if [[ -n "$battery" ]]; then
        echo "  battery:   $(softbar $battery)"
    fi
}

# Journal-style countdown timer
countdown() {
    local seconds=${1:-1500}
    local label=${2:-"session"}
    echo "${_TV_SAGE}▸ ${label} started${_TV_RESET}"
    while [[ $seconds -gt 0 ]]; do
        printf "\r  ${_TV_GOLD}%02d:%02d${_TV_RESET} remaining" $((seconds/60)) $((seconds%60))
        sleep 1
        ((seconds--))
    done
    printf "\r  ${_TV_SAGE}%02d:%02d${_TV_RESET} ${_TV_GOLD}done.${_TV_RESET}           \n" 0 0
    echo "\a"
    notice "${label} complete"
}

# Playlist display
playlist() {
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}♫ now playing${_TV_RESET}"
    echo ""
    echo "  ${_TV_ROSE}▸${_TV_RESET} ${_TV_CREAM}nujabes${_TV_RESET}        ${_TV_DIM}feather${_TV_RESET}"
    echo "  ${_TV_DIM}│${_TV_RESET} ${_TV_DIM}jinsang${_TV_RESET}        ${_TV_DIM}solitude${_TV_RESET}"
    echo "  ${_TV_DIM}│${_TV_RESET} ${_TV_DIM}tomppabeats${_TV_RESET}    ${_TV_DIM}monday loop${_TV_RESET}"
    echo "  ${_TV_DIM}│${_TV_RESET} ${_TV_DIM}idealism${_TV_RESET}       ${_TV_DIM}controlla${_TV_RESET}"
    echo "  ${_TV_DIM}│${_TV_RESET} ${_TV_DIM}kupla${_TV_RESET}          ${_TV_DIM}owls of the night${_TV_RESET}"
    echo ""
}

# Help: list all commands
mujihelp() {
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ commands${_TV_RESET}"
    echo ""
    echo "  ${_TV_SAGE}look${_TV_RESET}         list files"
    echo "  ${_TV_SAGE}browse${_TV_RESET}       list files (detailed)"
    echo "  ${_TV_SAGE}gather${_TV_RESET}       open folder in Finder"
    echo "  ${_TV_SAGE}layout${_TV_RESET}       show directory tree"
    echo "  ${_TV_SAGE}go${_TV_RESET}           change directory"
    echo "  ${_TV_SAGE}refresh${_TV_RESET}      reload shell config"
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ git${_TV_RESET}"
    echo ""
    echo "  ${_TV_SAGE}save${_TV_RESET}         stage all + commit"
    echo "  ${_TV_SAGE}stash${_TV_RESET}        git stash"
    echo "  ${_TV_SAGE}unstash${_TV_RESET}      git stash pop"
    echo "  ${_TV_SAGE}branch${_TV_RESET}       git checkout"
    echo "  ${_TV_SAGE}status${_TV_RESET}       show project stats"
    echo "  ${_TV_SAGE}undo${_TV_RESET}         soft reset last commit"
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ utilities${_TV_RESET}"
    echo ""
    echo "  ${_TV_SAGE}sip${_TV_RESET}          system info"
    echo "  ${_TV_SAGE}wellness${_TV_RESET}     disk/memory/battery bars"
    echo "  ${_TV_SAGE}focus${_TV_RESET}        open top"
    echo "  ${_TV_SAGE}recall${_TV_RESET}       recent command history"
    echo "  ${_TV_SAGE}tally${_TV_RESET}        count lines in file"
    echo "  ${_TV_SAGE}countdown${_TV_RESET}    countdown e.g. countdown 300"
    echo "  ${_TV_SAGE}notice${_TV_RESET}       show popup e.g. notice 'done'"
    echo "  ${_TV_SAGE}playlist${_TV_RESET}     show lofi playlist"
    echo "  ${_TV_SAGE}about${_TV_RESET}        about this theme"
    echo "  ${_TV_SAGE}mujihelp${_TV_RESET}     this screen"
    echo ""
}
