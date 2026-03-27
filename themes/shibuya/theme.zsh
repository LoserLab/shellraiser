# ╔══════════════════════════════════════════════╗
# ║           SHIBUYA — shellraiser                ║
# ╚══════════════════════════════════════════════╝
# Shell theme: prompt, splash screen, aliases, utilities
# Aesthetic: vaporwave, sunset gradients, dreamy nostalgia

# ── Guard: only load once per shell ──
[[ -n "$SHELLRAISER_LOADED" ]] && return
export SHELLRAISER_LOADED=1

# ── Colors ──
_TV_PINK=$'\033[38;2;255;113;206m'
_TV_CYAN=$'\033[38;2;1;205;254m'
_TV_LILAC=$'\033[38;2;183;103;255m'
_TV_MINT=$'\033[38;2;5;255;161m'
_TV_SUNSET=$'\033[38;2;255;107;107m'
_TV_GOLD=$'\033[38;2;254;202;87m'
_TV_DIM=$'\033[38;2;61;42;92m'
_TV_WHITE=$'\033[38;2;196;181;216m'
_TV_RESET=$'\033[0m'
_TV_BOLD=$'\033[1m'

# ── Splash Screen ──
shellraiser_splash() {
    clear
    echo ""
    echo "${_TV_DIM}  ┌──────────────────────────────────────────────────────┐${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_PINK}${_TV_BOLD}███████╗██╗  ██╗██╗██████╗ ██╗   ██╗██╗   ██╗ █████╗${_TV_RESET} ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_PINK}${_TV_BOLD}██╔════╝██║  ██║██║██╔══██╗██║   ██║╚██╗ ██╔╝██╔══██╗${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_SUNSET}${_TV_BOLD}███████╗███████║██║██████╔╝██║   ██║ ╚████╔╝ ███████║${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_LILAC}${_TV_BOLD}╚════██║██╔══██║██║██╔══██╗██║   ██║  ╚██╔╝  ██╔══██║${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_CYAN}${_TV_BOLD}███████║██║  ██║██║██████╔╝╚██████╔╝   ██║   ██║  ██║${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}   ${_TV_DIM}╚══════╝╚═╝  ╚═╝╚═╝╚═════╝  ╚═════╝    ╚═╝   ╚═╝  ╚═╝${_TV_RESET}${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}            ${_TV_LILAC}渋谷${_TV_RESET}  ${_TV_DIM}x${_TV_RESET}  ${_TV_PINK}ウェーブ${_TV_RESET}                    ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_CYAN}S H I B U Y A  O S  v 1 . 0${_TV_RESET}                   ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_DIM}────────────────────────────────${_TV_RESET}               ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_WHITE}接続中...${_TV_RESET} ${_TV_MINT}$(whoami)@$(hostname -s)${_TV_RESET}${_TV_DIM}                   │${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_WHITE}美学...${_TV_RESET}   ${_TV_MINT}$(sw_vers -productName 2>/dev/null) $(sw_vers -productVersion 2>/dev/null)${_TV_RESET}${_TV_DIM}                 │${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}     ${_TV_PINK}A E S T H E T I C${_TV_RESET}  ${_TV_DIM}//${_TV_RESET}  ${_TV_LILAC}$(date '+%Y')${_TV_RESET}               ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  │${_TV_RESET}                                                      ${_TV_DIM}│${_TV_RESET}"
    echo "${_TV_DIM}  └──────────────────────────────────────────────────────┘${_TV_RESET}"
    echo ""
}

# Show splash on new interactive shell
shellraiser_splash

# ── Prompt ──
# Filled block, lilac path, cyan arrow. Dim block on failure.
PROMPT='%(?.%F{#FF71CE}▓.%F{#3D2A5C}▓)%f %F{#B967FF}%~%f %F{#01CDFE}»%f '
RPROMPT='%F{#3D2A5C}%*%f'

# ── Aliases: Vaporwave Commands ──
alias look='ls'
alias browse='ls -la'
alias open_here='open .'
alias layout='tree -L 2 2>/dev/null || find . -maxdepth 2 -type d'
alias drift='cd'
alias reload='source ~/.zshrc'
alias specs='echo "${_TV_PINK}▸ S Y S T E M${_TV_RESET}"; echo "  CPU:    $(sysctl -n hw.ncpu) cores"; echo "  RAM:    $(( $(sysctl -n hw.memsize) / 1073741824 ))GB"; echo "  UPTIME: $(uptime | sed "s/.*up //" | sed "s/,.*load.*//")"'
alias topview='top'
alias recent='history | tail -20'
alias lines='wc -l'
alias save='git add -A && git commit'
alias stash='git stash'
alias unstash='git stash pop'
alias checkout='git checkout'
alias gitstatus='echo "${_TV_LILAC}▸ R E P O${_TV_RESET}"; echo "  COMMITS: $(git rev-list --count HEAD 2>/dev/null || echo 0)"; echo "  BRANCH:  $(git branch --show-current 2>/dev/null || echo none)"; echo "  CHANGES: $(git status --short 2>/dev/null | wc -l | tr -d " ") files"'
alias undo='git reset --soft HEAD~1'
alias credits='echo "${_TV_PINK}▸ C R E D I T S${_TV_RESET}"; echo "  Theme: SHIBUYA by heathen"; echo "  ${_TV_DIM}x.com/heathenft${_TV_RESET}"'

# ── Utility Functions ──

# Dreamy notification
dream() {
    echo ""
    echo "  ${_TV_LILAC}╔════════════════════════════════════╗${_TV_RESET}"
    echo "  ${_TV_LILAC}║${_TV_RESET}  ${_TV_PINK}${_TV_BOLD}☾ $1${_TV_RESET}"
    echo "  ${_TV_LILAC}╚════════════════════════════════════╝${_TV_RESET}"
    echo ""
}

# Gradient bar visualization (pass a value 0-100)
wavebar() {
    local val=${1:-50}
    local max=20
    local filled=$(( val * max / 100 ))
    local empty=$(( max - filled ))
    local bar=""
    for ((i=0; i<filled; i++)); do bar+="█"; done
    for ((i=0; i<empty; i++)); do bar+="░"; done

    local color="${_TV_MINT}"
    [[ $val -lt 75 ]] && color="${_TV_CYAN}"
    [[ $val -lt 50 ]] && color="${_TV_LILAC}"
    [[ $val -lt 25 ]] && color="${_TV_PINK}"

    echo "${color}${bar}${_TV_RESET} ${val}%"
}

# Vibe check
vibes() {
    echo "${_TV_LILAC}${_TV_BOLD}☾ V I B E  C H E C K${_TV_RESET}"
    local disk_pct=$(df -H / | tail -1 | awk '{print $5}' | tr -d '%')
    local disk_free=$(( 100 - disk_pct ))
    echo "  ${_TV_WHITE}disk free${_TV_RESET}  $(wavebar $disk_free)"

    local mem_pressure=$(memory_pressure 2>/dev/null | grep "percentage" | head -1 | awk '{print $NF}' | tr -d '%')
    if [[ -n "$mem_pressure" ]]; then
        local mem_free=$(( 100 - mem_pressure ))
        echo "  ${_TV_WHITE}memory${_TV_RESET}     $(wavebar $mem_free)"
    fi

    local battery=$(pmset -g batt 2>/dev/null | grep -o '[0-9]*%' | head -1 | tr -d '%')
    if [[ -n "$battery" ]]; then
        echo "  ${_TV_WHITE}battery${_TV_RESET}    $(wavebar $battery)"
    fi
}

# Countdown timer
countdown() {
    local seconds=${1:-1500}
    local label=${2:-"SESSION"}
    echo "${_TV_CYAN}▸ ${label} STARTED${_TV_RESET}"
    while [[ $seconds -gt 0 ]]; do
        printf "\r  ${_TV_GOLD}%02d:%02d${_TV_RESET} remaining" $((seconds/60)) $((seconds%60))
        sleep 1
        ((seconds--))
    done
    printf "\r  ${_TV_MINT}%02d:%02d${_TV_RESET} ${_TV_PINK}COMPLETE${_TV_RESET}          \n" 0 0
    echo "\a"
    dream "${label} COMPLETE"
}

# Radio / now playing
radio() {
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}♫ N O W  P L A Y I N G${_TV_RESET}  ${_TV_DIM}───────────────────${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}01${_TV_RESET} ${_TV_DIM}│${_TV_RESET} ${_TV_WHITE}リサフランク420 / 現代のコンピュー${_TV_RESET}"
    echo "  ${_TV_CYAN}02${_TV_RESET} ${_TV_DIM}│${_TV_RESET} ${_TV_LILAC}mall_soft.exe${_TV_RESET}"
    echo "  ${_TV_CYAN}03${_TV_RESET} ${_TV_DIM}│${_TV_RESET} ${_TV_PINK}Sunset Boulevard (夕暮れ)${_TV_RESET}"
    echo "  ${_TV_CYAN}04${_TV_RESET} ${_TV_DIM}│${_TV_RESET} ${_TV_LILAC}palm_dreams_96.wav${_TV_RESET}"
    echo "  ${_TV_CYAN}05${_TV_RESET} ${_TV_DIM}│${_TV_RESET} ${_TV_PINK}ＤＥＬＵＸＥ  ＬＩＦＥ${_TV_RESET}"
    echo ""
}

# Palm tree ASCII art
palm() {
    echo "          ${_TV_MINT}    ,##,${_TV_RESET}"
    echo "          ${_TV_MINT}   #####${_TV_RESET}"
    echo "          ${_TV_MINT}   #####${_TV_RESET}"
    echo "          ${_TV_MINT} ,##${_TV_LILAC}'${_TV_MINT}## ,${_TV_LILAC}'${_TV_RESET}"
    echo "          ${_TV_MINT}##${_TV_LILAC}'${_TV_MINT} ####${_TV_LILAC}'${_TV_RESET}"
    echo "         ${_TV_MINT}##${_TV_LILAC}'${_TV_MINT}  ###${_TV_LILAC}'${_TV_MINT}  ,#${_TV_RESET}"
    echo "        ${_TV_MINT}##${_TV_LILAC}'${_TV_MINT}   ,${_TV_LILAC}'${_TV_MINT}  ,##${_TV_LILAC}'${_TV_RESET}"
    echo "       ${_TV_MINT}#${_TV_LILAC}'${_TV_MINT}     ${_TV_LILAC}'${_TV_MINT} ,##${_TV_LILAC}'${_TV_RESET}"
    echo "       ${_TV_LILAC}'${_TV_MINT}       ##${_TV_LILAC}'${_TV_RESET}"
    echo "              ${_TV_PINK}║║${_TV_RESET}"
    echo "              ${_TV_PINK}║║${_TV_RESET}"
    echo "              ${_TV_PINK}║║${_TV_RESET}"
    echo "              ${_TV_SUNSET}║║${_TV_RESET}"
    echo "              ${_TV_SUNSET}║║${_TV_RESET}"
    echo "         ${_TV_DIM}─────╨╨─────${_TV_RESET}"
}

# Help: list all commands
shibuyahelp() {
    echo ""
    echo "  ${_TV_PINK}${_TV_BOLD}▸ C O M M A N D S${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}look${_TV_RESET}         list files"
    echo "  ${_TV_CYAN}browse${_TV_RESET}       list files (detailed)"
    echo "  ${_TV_CYAN}open_here${_TV_RESET}    open folder in Finder"
    echo "  ${_TV_CYAN}layout${_TV_RESET}       show directory tree"
    echo "  ${_TV_CYAN}drift${_TV_RESET}        change directory"
    echo "  ${_TV_CYAN}reload${_TV_RESET}       reload shell config"
    echo ""
    echo "  ${_TV_LILAC}${_TV_BOLD}▸ G I T${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}save${_TV_RESET}         stage all + commit"
    echo "  ${_TV_CYAN}stash${_TV_RESET}        git stash"
    echo "  ${_TV_CYAN}unstash${_TV_RESET}      git stash pop"
    echo "  ${_TV_CYAN}checkout${_TV_RESET}     git checkout"
    echo "  ${_TV_CYAN}gitstatus${_TV_RESET}    show repo stats"
    echo "  ${_TV_CYAN}undo${_TV_RESET}         soft reset last commit"
    echo ""
    echo "  ${_TV_SUNSET}${_TV_BOLD}▸ V I B E S${_TV_RESET}"
    echo ""
    echo "  ${_TV_CYAN}specs${_TV_RESET}        system info"
    echo "  ${_TV_CYAN}vibes${_TV_RESET}        disk/memory/battery bars"
    echo "  ${_TV_CYAN}radio${_TV_RESET}        now playing"
    echo "  ${_TV_CYAN}palm${_TV_RESET}         palm tree"
    echo "  ${_TV_CYAN}countdown${_TV_RESET}    timer e.g. countdown 300"
    echo "  ${_TV_CYAN}dream${_TV_RESET}        show popup e.g. dream 'WOW'"
    echo "  ${_TV_CYAN}credits${_TV_RESET}      about this theme"
    echo "  ${_TV_CYAN}shibuyahelp${_TV_RESET}  this screen"
    echo ""
}
