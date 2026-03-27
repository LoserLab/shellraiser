# ╔══════════════════════════════════════════════╗
# ║              1UP — shellraiser                  ║
# ╚══════════════════════════════════════════════╝
# Shell theme: prompt, splash screen, aliases, utilities

# ── Guard: only load once per shell ──
[[ -n "$SHELLRAISER_LOADED" ]] && return
export SHELLRAISER_LOADED=1

# ── Colors ──
_TV_GREEN=$'\033[38;2;51;255;0m'
_TV_GOLD=$'\033[38;2;255;225;0m'
_TV_RED=$'\033[38;2;255;0;68m'
_TV_CYAN=$'\033[38;2;0;255;204m'
_TV_MAGENTA=$'\033[38;2;255;0;255m'
_TV_DIM=$'\033[38;2;68;68;68m'
_TV_RESET=$'\033[0m'
_TV_BOLD=$'\033[1m'

# ── Splash Screen ──
shellraiser_splash() {
    clear
    echo ""
    echo "${_TV_DIM}    ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░${_TV_RESET}                                          ${_TV_GREEN}░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░${_TV_RESET}     ${_TV_GOLD}${_TV_BOLD} ▄█   █  █  ▀█▀▀█▄${_TV_RESET}               ${_TV_GREEN}░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░${_TV_RESET}     ${_TV_GOLD}${_TV_BOLD} ██   █  █   █▄▄█▀${_TV_RESET}               ${_TV_GREEN}░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░${_TV_RESET}     ${_TV_GOLD}${_TV_BOLD} ▀█▄  ▀▄▄▀   █${_TV_RESET}                    ${_TV_GREEN}░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░${_TV_RESET}                                          ${_TV_GREEN}░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_GREEN}░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █                                            █${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_RESET}       ${_TV_GREEN}${_TV_BOLD}▸▸  INSERT COIN TO PLAY  ◂◂${_TV_RESET}       ${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █                                            █${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_RESET}  ${_TV_CYAN}1UP${_TV_RESET}                ${_TV_RED}HI-SCORE${_TV_RESET}          ${_TV_CYAN}2UP${_TV_RESET}  ${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █${_TV_RESET}  ${_TV_GREEN}$(printf '%06d' $(git rev-list --count HEAD 2>/dev/null || echo 0))${_TV_RESET}                ${_TV_GOLD}050000${_TV_RESET}          ${_TV_GREEN}000${_TV_RESET}  ${_TV_DIM}█${_TV_RESET}"
    echo "${_TV_DIM}    █                                            █${_TV_RESET}"
    echo "${_TV_DIM}    ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀${_TV_RESET}"
    echo ""
    echo "  ${_TV_DIM}$(date '+%Y.%m.%d')  //  $(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)  //  $(whoami)@$(hostname -s)${_TV_RESET}"
    echo ""
}

# Show splash on new interactive shell
shellraiser_splash

# ── Prompt ──
# Three hearts = lives. All green when last command succeeded.
# Lose a life (red heart) when last command failed.
PROMPT='%(?.%F{#33FF00}♥♥♥.%F{#FF0044}♥%F{#33FF00}♥♥)%f %F{#FFE100}%~%f %F{#33FF00}▶%f '
RPROMPT='%F{#444444}%*%f'

# ── Aliases: Game Commands ──
alias look='ls'
alias inventory='ls -la'
alias loot='open .'
alias map='tree -L 2 2>/dev/null || find . -maxdepth 2 -type d'
alias warp='cd'
alias respawn='source ~/.zshrc'
alias hp='echo "${_TV_GREEN}▸ SYSTEM STATUS${_TV_RESET}"; echo "  CPU:    $(sysctl -n hw.ncpu) cores"; echo "  RAM:    $(( $(sysctl -n hw.memsize) / 1073741824 ))GB"; echo "  UPTIME: $(uptime | sed "s/.*up //" | sed "s/,.*load.*//")"'
alias bossfight='top'
alias cheat='history | tail -20'
alias xp='wc -l'
alias save='git add -A && git commit'
alias quicksave='git stash'
alias quickload='git stash pop'
alias load='git checkout'
alias score='echo "${_TV_GOLD}▸ SCORE${_TV_RESET}"; echo "  COMMITS: $(git rev-list --count HEAD 2>/dev/null || echo 0)"; echo "  BRANCH:  $(git branch --show-current 2>/dev/null || echo none)"; echo "  STATUS:  $(git status --short 2>/dev/null | wc -l | tr -d " ") modified"'
alias rage='git reset --hard HEAD'
alias credits='echo "${_TV_GOLD}▸ CREDITS${_TV_RESET}"; echo "  Theme: 1UP by heathen"; echo "  ${_TV_DIM}x.com/heathenft${_TV_RESET}"'

# ── Utility Functions ──

# Achievement popup
achievement() {
    echo ""
    echo "  ${_TV_GOLD}╔════════════════════════════════════╗${_TV_RESET}"
    echo "  ${_TV_GOLD}║  ${_TV_GREEN}★ ACHIEVEMENT UNLOCKED ★${_TV_GOLD}          ║${_TV_RESET}"
    echo "  ${_TV_GOLD}║  ${_TV_RESET}$1"
    echo "  ${_TV_GOLD}╚════════════════════════════════════╝${_TV_RESET}"
    echo ""
}

# Power bar visualization (pass a value 0-100)
powerbar() {
    local val=${1:-50}
    local max=20
    local filled=$(( val * max / 100 ))
    local empty=$(( max - filled ))
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    local color="${_TV_GREEN}"
    [[ $val -lt 50 ]] && color="${_TV_GOLD}"
    [[ $val -lt 25 ]] && color="${_TV_RED}"

    echo "${color}${bar}${_TV_RESET} ${val}%"
}

# Disk and memory bars
stats() {
    echo "${_TV_GOLD}▸ PLAYER STATS${_TV_RESET}"
    local disk_pct=$(df -H / | tail -1 | awk '{print $5}' | tr -d '%')
    local disk_used=$(( 100 - disk_pct ))
    echo "  DISK FREE: $(powerbar $disk_used)"

    local mem_pressure=$(memory_pressure 2>/dev/null | grep "percentage" | head -1 | awk '{print $NF}' | tr -d '%')
    if [[ -n "$mem_pressure" ]]; then
        local mem_free=$(( 100 - mem_pressure ))
        echo "  MEMORY:    $(powerbar $mem_free)"
    fi

    local battery=$(pmset -g batt 2>/dev/null | grep -o '[0-9]*%' | head -1 | tr -d '%')
    if [[ -n "$battery" ]]; then
        echo "  BATTERY:   $(powerbar $battery)"
    fi
}

# Countdown timer (pomodoro style)
countdown() {
    local seconds=${1:-1500}
    local label=${2:-"ROUND"}
    echo "${_TV_GREEN}▸ ${label} START${_TV_RESET}"
    while [[ $seconds -gt 0 ]]; do
        printf "\r  ${_TV_GOLD}%02d:%02d${_TV_RESET} remaining" $((seconds/60)) $((seconds%60))
        sleep 1
        ((seconds--))
    done
    printf "\r  ${_TV_GREEN}%02d:%02d${_TV_RESET} ${_TV_GOLD}COMPLETE!${_TV_RESET}       \n" 0 0
    echo "\a"
    achievement "${label} COMPLETE"
}

# Help: list all game commands
gamehelp() {
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ GAME COMMANDS${_TV_RESET}"
    echo ""
    echo "  ${_TV_GREEN}look${_TV_RESET}         list files"
    echo "  ${_TV_GREEN}inventory${_TV_RESET}    list files (detailed)"
    echo "  ${_TV_GREEN}loot${_TV_RESET}         open current folder in Finder"
    echo "  ${_TV_GREEN}map${_TV_RESET}          show directory tree"
    echo "  ${_TV_GREEN}warp${_TV_RESET}         change directory"
    echo "  ${_TV_GREEN}respawn${_TV_RESET}      reload shell config"
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ GIT MOVES${_TV_RESET}"
    echo ""
    echo "  ${_TV_GREEN}save${_TV_RESET}         stage all + commit"
    echo "  ${_TV_GREEN}quicksave${_TV_RESET}    git stash"
    echo "  ${_TV_GREEN}quickload${_TV_RESET}    git stash pop"
    echo "  ${_TV_GREEN}load${_TV_RESET}         git checkout"
    echo "  ${_TV_GREEN}score${_TV_RESET}        show git stats"
    echo ""
    echo "  ${_TV_GOLD}${_TV_BOLD}▸ POWER-UPS${_TV_RESET}"
    echo ""
    echo "  ${_TV_GREEN}hp${_TV_RESET}           system info"
    echo "  ${_TV_GREEN}stats${_TV_RESET}        disk/memory/battery bars"
    echo "  ${_TV_GREEN}bossfight${_TV_RESET}    open top"
    echo "  ${_TV_GREEN}cheat${_TV_RESET}        recent command history"
    echo "  ${_TV_GREEN}xp${_TV_RESET}           count lines in file"
    echo "  ${_TV_GREEN}countdown${_TV_RESET}    timer (seconds) e.g. countdown 300"
    echo "  ${_TV_GREEN}achievement${_TV_RESET}  show popup e.g. achievement 'FIRST COMMIT'"
    echo "  ${_TV_GREEN}credits${_TV_RESET}      about this theme"
    echo "  ${_TV_GREEN}gamehelp${_TV_RESET}     this screen"
    echo ""
}
