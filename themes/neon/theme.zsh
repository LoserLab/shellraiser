# ╔══════════════════════════════════════════════╗
# ║             NEON — shellraiser                 ║
# ╚══════════════════════════════════════════════╝
# Shell theme: prompt, splash screen, aliases, utilities
# Aesthetic: cyberpunk, hacker, neon-lit terminal

# ── Guard: only load once per shell ──
[[ -n "$SHELLRAISER_LOADED" ]] && return
export SHELLRAISER_LOADED=1

# ── Colors ──
_TV_CYAN=$'\033[38;2;0;255;254m'
_TV_PINK=$'\033[38;2;255;46;151m'
_TV_YELLOW=$'\033[38;2;252;238;9m'
_TV_GREEN=$'\033[38;2;0;255;136m'
_TV_RED=$'\033[38;2;255;51;51m'
_TV_ORANGE=$'\033[38;2;255;136;0m'
_TV_DIM=$'\033[38;2;30;58;95m'
_TV_WHITE=$'\033[38;2;200;214;229m'
_TV_RESET=$'\033[0m'
_TV_BOLD=$'\033[1m'

# ── Splash Screen ──
shellraiser_splash() {
    clear
    echo ""
    echo "${_TV_DIM}  ┌──────────────────────────────────────────────────────┐${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}███╗   ██╗███████╗ ██████╗ ███╗   ██╗${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}████╗  ██║██╔════╝██╔═══██╗████╗  ██║${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}██╔██╗ ██║█████╗  ██║   ██║██╔██╗ ██║${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}██║╚██╗██║██╔══╝  ██║   ██║██║╚██╗██║${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}██║ ╚████║███████╗╚██████╔╝██║ ╚████║${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}${_TV_BOLD}╚═╝  ╚═══╝╚══════╝ ╚═════╝ ╚═╝  ╚═══╝${_TV_RESET}            ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}       ${_TV_PINK}${_TV_BOLD}N E O N   O S   //   N E U R A L   v4.2.0${_TV_RESET}      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  └──────────────────────────────────────────────────────┘${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}[${_TV_CYAN}SYS${_TV_DIM}]${_TV_RESET} ${_TV_WHITE}Initializing neural handshake...${_TV_RESET}"
    echo "  ${_TV_DIM}[${_TV_GREEN}OK ${_TV_DIM}]${_TV_RESET} ${_TV_WHITE}NEURAL LINK${_TV_RESET}      ${_TV_GREEN}CONNECTED${_TV_RESET}"
    echo "  ${_TV_DIM}[${_TV_GREEN}OK ${_TV_DIM}]${_TV_RESET} ${_TV_WHITE}IDENTITY${_TV_RESET}         ${_TV_CYAN}$(whoami)@$(hostname -s)${_TV_RESET}"
    echo "  ${_TV_DIM}[${_TV_GREEN}OK ${_TV_DIM}]${_TV_RESET} ${_TV_WHITE}SYSTEM${_TV_RESET}           ${_TV_CYAN}$(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}$(date '+%Y.%m.%d // %H:%M:%S') // SESSION #0x$(printf '%04X' $$)${_TV_RESET}"
    echo ""
}

# Show splash on new interactive shell
shellraiser_splash

# ── Prompt ──
# Lambda bracket, yellow path, pink chevron. Red lambda on failure.
PROMPT='%(?.%F{#00FFFE}[λ].%F{#FF3333}[λ])%f %F{#FCEE09}%~%f %F{#FF2E97}≫%f '
RPROMPT='%F{#1E3A5F}%*%f'

# ── Aliases: Hacker Commands ──
alias scan='ls'
alias probe='ls -la'
alias extract='open .'
alias netmap='tree -L 2 2>/dev/null || find . -maxdepth 2 -type d'
alias jack='cd'
alias reboot='source ~/.zshrc'
alias sysinfo='echo "${_TV_PINK}▸ SYSTEM STATUS${_TV_RESET}"; echo "  CPU:    $(sysctl -n hw.ncpu) cores"; echo "  RAM:    $(( $(sysctl -n hw.memsize) / 1073741824 ))GB"; echo "  UPTIME: $(uptime | sed "s/.*up //" | sed "s/,.*load.*//")"'
alias topproc='top'
alias history_dump='history | tail -20'
alias linecount='wc -l'
alias commit='git add -A && git commit'
alias stash='git stash'
alias unstash='git stash pop'
alias checkout='git checkout'
alias gitstat='echo "${_TV_CYAN}▸ REPO STATUS${_TV_RESET}"; echo "  COMMITS: $(git rev-list --count HEAD 2>/dev/null || echo 0)"; echo "  BRANCH:  $(git branch --show-current 2>/dev/null || echo none)"; echo "  CHANGES: $(git status --short 2>/dev/null | wc -l | tr -d " ") files"'
alias rollback='git reset --hard HEAD'
alias credits='echo "${_TV_CYAN}▸ CREDITS${_TV_RESET}"; echo "  Theme: NEON by heathen"; echo "  ${_TV_DIM}x.com/heathenft${_TV_RESET}"'

# ── Utility Functions ──

# Alert notification
alert() {
    echo ""
    echo "  ${_TV_CYAN}╔════════════════════════════════════╗${_TV_RESET}"
    echo "  ${_TV_CYAN}║${_TV_RESET}  ${_TV_PINK}${_TV_BOLD}▸ ALERT${_TV_RESET}: $1"
    echo "  ${_TV_CYAN}╚════════════════════════════════════╝${_TV_RESET}"
    echo ""
}

# Neon bar visualization (pass a value 0-100)
neonbar() {
    local val=${1:-50}
    local max=20
    local filled=$(( val * max / 100 ))
    local empty=$(( max - filled ))
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    local color="${_TV_CYAN}"
    [[ $val -lt 50 ]] && color="${_TV_YELLOW}"
    [[ $val -lt 25 ]] && color="${_TV_RED}"

    echo "${color}${bar}${_TV_RESET} ${val}%"
}

# System diagnostics
diagnostics() {
    echo "${_TV_PINK}${_TV_BOLD}▸ SYSTEM DIAGNOSTICS${_TV_RESET}"
    local disk_pct=$(df -H / | tail -1 | awk '{print $5}' | tr -d '%')
    local disk_free=$(( 100 - disk_pct ))
    echo "  DISK FREE: $(neonbar $disk_free)"

    local mem_pressure=$(memory_pressure 2>/dev/null | grep "percentage" | head -1 | awk '{print $NF}' | tr -d '%')
    if [[ -n "$mem_pressure" ]]; then
        local mem_free=$(( 100 - mem_pressure ))
        echo "  MEMORY:    $(neonbar $mem_free)"
    fi

    local battery=$(pmset -g batt 2>/dev/null | grep -o '[0-9]*%' | head -1 | tr -d '%')
    if [[ -n "$battery" ]]; then
        echo "  BATTERY:   $(neonbar $battery)"
    fi
}

# Countdown timer
countdown() {
    local seconds=${1:-1500}
    local label=${2:-"OPERATION"}
    echo "${_TV_CYAN}▸ ${label} INITIATED${_TV_RESET}"
    while [[ $seconds -gt 0 ]]; do
        printf "\r  ${_TV_YELLOW}%02d:%02d${_TV_RESET} remaining" $((seconds/60)) $((seconds%60))
        sleep 1
        ((seconds--))
    done
    printf "\r  ${_TV_GREEN}%02d:%02d${_TV_RESET} ${_TV_CYAN}COMPLETE${_TV_RESET}          \n" 0 0
    echo "\a"
    alert "${label} COMPLETE"
}

# Network-style scan display
netscan() {
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}▸ NETWORK SCAN${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}PORT    STATUS     SERVICE          LATENCY${_TV_RESET}"

    local ports=("22:SSH" "80:HTTP" "443:HTTPS" "3000:DEV-SERVER" "5432:POSTGRES" "8080:PROXY")
    for entry in "${ports[@]}"; do
        local port="${entry%%:*}"
        local service="${entry##*:}"
        if nc -z localhost "$port" 2>/dev/null; then
            printf "  ${_TV_CYAN}%-7s${_TV_RESET} ${_TV_GREEN}OPEN${_TV_RESET}       ${_TV_WHITE}%-16s${_TV_RESET} ${_TV_GREEN}local${_TV_RESET}\n" "$port" "$service"
        else
            printf "  ${_TV_CYAN}%-7s${_TV_RESET} ${_TV_DIM}CLOSED${_TV_RESET}     ${_TV_DIM}%-16s${_TV_RESET} ${_TV_DIM}---${_TV_RESET}\n" "$port" "$service"
        fi
    done
    echo ""
}

# Help: list all commands
neonhelp() {
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}▸ COMMANDS${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}scan${_TV_RESET}         list files"
    echo "  ${_TV_CYAN}probe${_TV_RESET}        list files (detailed)"
    echo "  ${_TV_CYAN}extract${_TV_RESET}      open folder in Finder"
    echo "  ${_TV_CYAN}netmap${_TV_RESET}       show directory tree"
    echo "  ${_TV_CYAN}jack${_TV_RESET}         change directory"
    echo "  ${_TV_CYAN}reboot${_TV_RESET}       reload shell config"
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}▸ GIT OPS${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}commit${_TV_RESET}       stage all + commit"
    echo "  ${_TV_CYAN}stash${_TV_RESET}        git stash"
    echo "  ${_TV_CYAN}unstash${_TV_RESET}      git stash pop"
    echo "  ${_TV_CYAN}checkout${_TV_RESET}     git checkout"
    echo "  ${_TV_CYAN}gitstat${_TV_RESET}      show repo stats"
    echo "  ${_TV_CYAN}rollback${_TV_RESET}     hard reset to HEAD"
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}▸ TOOLS${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}sysinfo${_TV_RESET}      system info"
    echo "  ${_TV_CYAN}diagnostics${_TV_RESET}  disk/memory/battery bars"
    echo "  ${_TV_CYAN}netscan${_TV_RESET}      scan local ports"
    echo "  ${_TV_CYAN}topproc${_TV_RESET}      open top"
    echo "  ${_TV_CYAN}countdown${_TV_RESET}    timer e.g. countdown 300"
    echo "  ${_TV_CYAN}alert${_TV_RESET}        show popup e.g. alert 'BREACH'"
    echo "  ${_TV_CYAN}credits${_TV_RESET}      about this theme"
    echo "  ${_TV_CYAN}neonhelp${_TV_RESET}     this screen"
    echo ""
}
