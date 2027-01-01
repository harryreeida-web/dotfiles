# ====================
# || ==> BASHRC <== ||
# ====================

# =====================================================================
# INITIALIZATION
# =====================================================================

# === Interactivity check ===
[[ $- != *i* ]] && return

# === Set/Check Console Font & Color Capabilities ===
[[ $TERM == @(linux|linux-16color) ]] && export __ASCIILIMIT=1
[[ $TERM == "linux" ]] && export TERM="linux-16color"

# === XDG Base Directory Compliance ===
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_BIN_HOME="${XDG_BIN_HOME:-$HOME/.local/bin}"

export XDG_DESKTOP_DIR="${XDG_DESKTOP_DIR:-$HOME/Desktop}"
export XDG_DOWNLOAD_DIR="${XDG_DOWNLOAD_DIR:-$HOME/Downloads}"
export XDG_DOCUMENTS_DIR="${XDG_DOCUMENTS_DIR:-$HOME/Documents}"
export XDG_MUSIC_DIR="${XDG_MUSIC_DIR:-$HOME/Music}"
export XDG_PICTURES_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}"
export XDG_VIDEOS_DIR="${XDG_VIDEOS_DIR:-$HOME/Videos}"
export XDG_PUBLICSHARE_DIR="${XDG_PUBLICSHARE_DIR:-$HOME/Public}"
export XDG_TEMPLATES_DIR="${XDG_TEMPLATES_DIR:-$HOME/Templates}"

# === Path Check ===
_pathcheck() { [[ -d ${2} ]] || mkdir -p ${2}; export ${1}=${2}; }

_pathcheck BASHSTATE "${XDG_STATE_HOME}/bash"
_pathcheck VIMSTATE "${XDG_STATE_HOME}/vim"
_pathcheck GOPATH "${XDG_DATA_HOME}/go"
_pathcheck GOMODCACHE "${XDG_CACHE_HOME}/go/pkg/mod"
_pathcheck CARGO_HOME "${XDG_DATA_HOME}/cargo"

# === Misc Envirmonment Parameters ===
[[ -d ${XDG_CONFIG_HOME}/gtk-2.0 ]] || mkdir -p ${XDG_CONFIG_HOME}/gtk-2.0
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc":"$XDG_CONFIG_HOME/gtk-2.0/gtkrc.mine"

# === Bash Profile Generation ===
[[ ! -f "${HOME}/.bash_profile" ]] && echo 'source $HOME/.bashrc' >> ${HOME}/.bash_profile

# === Clean Up ===
[[ -f "${HOME}/.bash_history" ]] && rm "${HOME}/.bash_history"
[[ -f "${HOME}/.viminfo" ]] && rm "${HOME}/.viminfo"

# =====================================================================
# GENERAL
# =====================================================================

shopt -s autocd cdspell checkwinsize cmdhist extglob globstar nocaseglob histappend lithist
shopt -s dirspell 2>/dev/null

export EDITOR="vim"
export VISUAL="$EDITOR"
export PAGER="less"
export LESS="--use-color -R -DN239 -DP10.239d -DS+kY -P \ ?f%f:Standard input. ?l(line\ %l?L/%L.)\ "
export MANROFFOPT=-P-cto
export MANLESS='\ MAN\ PAGE\ for\ $MAN_PN\ (?lline\ %l?L/%L.)\ '
export MANPAGER="less -Du+B -Dd+208"
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# =====================================================================
# PROMPT
# =====================================================================

export PROMPT_DIRTRIM=3
[[ $TERMUX_APP_PID ]] && PROMPTID='TERMUX' || PROMPTID='\u@\h'
[[ $__ASCIILIMIT ]] && P_sep1='▒' P_sep2='▒' P_sep3='▒' || P_sep1='' P_sep2='' P_sep3=''

PS1='\n\[\e[35m\]${P_sep1}\[\e[97;45m\]'
PS1+='${PROMPTID@P} \[\e[35;44m\]${P_sep2}\[\e[97m\] \w '
PS1+='${P_sep3}\[\e[97;40m\]${P_sep2}'
PS1+='\n\[\e[0;1;93m\]$\[\e[0m\] '

export PS1=$PS1

# =====================================================================
# KEYBINDS (Vi Mode)
# =====================================================================

set -o vi
bind 'set show-mode-in-prompt on'
bind 'set vi-ins-mode-string "\1\e[6 q\2"'
bind 'set vi-cmd-mode-string "\1\e[2 q\2"'

export KEYTIMEOUT=1

# === General Bindings ===
bind '"\C-r": reverse-search-history'
bind '" ": magic-space'
bind -m vi-insert  '"\C-l": "\C-uclear\n"'
bind -m vi-command '"\C-l": "ccclear\n"'
bind -m vi-insert  '"\C-o": "\C-uyazicd\n"'
bind -m vi-command '"\C-o": "ccyazicd\n"'

# === History Search (Arrow Keys) ===
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

# === Command Mode (vicmd) ===
bind -m vi-command '"U": redo'
bind -m vi-command '"k": history-search-backward'
bind -m vi-command '"j": history-search-forward'

# =====================================================================
# TAB COMPLETION SETTINGS
# =====================================================================

bind 'set completion-ignore-case on'
bind 'set show-all-if-ambiguous on'
bind 'set mark-directories on'
bind 'set menu-complete-display-prefix on'
bind 'TAB:menu-complete'
bind '"\e[Z": menu-complete-backward'

# === Include Hidden Files ===
shopt -s dotglob

# =====================================================================
# HISTORY CONFIGURATION
# =====================================================================

export HISTFILE="${BASHSTATE}/history"
HISTSIZE=10000
HISTFILESIZE=10000

# === Set Options ===
export HISTCONTROL=ignoreboth:erasedups
export HISTTIMEFORMAT="%F %T "

# === Share History Across Sessions ===
export PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

# =====================================================================
# ALIASES
# =====================================================================

# === Useful ===
alias shrc='${EDITOR} "$HOME/.bashrc"'
alias loadsh='source "$HOME/.bashrc"'
alias H='bat -lhelp -p'

# === Set Default Flags/Options ===
alias ls='ls -vF --color=auto --group-directories-first'
alias lsa='ls -A'
alias grep='grep -C1 -i --color=auto --group-separator="*===========================/ (...^. .^..) /===========================*"'
alias bat='bat --theme="ansi"'
alias info="info --vi-keys -v link-style=blue,underline -v active-link-style=cyan,underline,bold -v match-style=bgyellow,black"

# === Directory Navigation ===
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# === Alt Names & Typo Helpers ===
alias cleart='clear'
alias cleat='clear'
alias claer='clear'

# =====================================================================
# CUSTOM FUNCTIONS
# =====================================================================

# === Mkdir/Cd Combo ===
cmkdir() { mkdir $1 && cd $1; }

# === CD With Yazi ===
function yazicd() {
  local tmp cwd
  tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd <"$tmp"
  [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
  command rm -f -- "$tmp"
}

# === Ez Extractions ===
extract() {
  [[ "$1" == "help" || "$1" == "-h" || "$1" == "--help" || -z "$1" ]] && {
    echo -e "[\e[96mextract\e[0m]: Universal archive extractor (supports multiple files)."
    echo    "Usage: extract <archive> [archive...]"
    return 0; }

  local -a _FAIL
  local -i _ERROR
  _ex-report() {
    { $@ && echo -ne "[\e[32mOK\e[0m] $2 extracted successfully!"; } ||
    { echo -ne "[\e[31mERROR\e[0m] Failed to extract ${2}." && _FAIL+=( "$2" )
      [[ $2 == *.7z || $2 == *.rar ]] && echo -ne "\e[90m (${1%% *} might not be installed on system.)\e[0m"; }
    echo
  }

  for file in "$@"; do
    if [[ -f "$file" ]]; then
      echo -e "\e[96mExtracting\e[0m '\e[95;4m$file\e[0m'\e[96m...\e[0m"
      case "$file" in
        *.tar)     _ex-report "tar xf" "$file"     ;;
        *.tar.bz2) _ex-report "tar xjf" "$file"    ;;
        *.tbz2)    _ex-report "tar xjf" "$file"    ;;
        *.tar.xz)  _ex-report "tar xJf" "$file"    ;;
        *.txz)     _ex-report "tar xJf" "$file"    ;;
        *.tar.gz)  _ex-report "tar xzf" "$file"    ;;
        *.tgz)     _ex-report "tar xzf" "$file"    ;;
        *.bz2)     _ex-report "bunzip2" "$file"    ;;
        *.gz)      _ex-report "gunzip" "$file"     ;;
        *.zip)     _ex-report "unzip" "$file"      ;;
        *.rar)     _ex-report "unrar x" "$file"    ;;
        *.Z)       _ex-report "uncompress" "$file" ;;
        *.7z)      _ex-report "7z x" "$file"       ;;
        *.obt)     _ex-report "tar -xzf" "$file" "--directory=${HOME}/.themes/" && echo -e " \e[90m(.obt file extracted to ${HOME}/.theme/)\e[0m" ;;
        *)         echo -e "[\e[31mERROR\e[0m] '\e[95;4m$file\e[0m' cannot be extracted via extract()." && ((_ERROR++)) ;;
      esac
    else
      echo -e "[\e[31mERROR\e[0m] '\e[95;4m$file\e[0m' is not a valid file path." && ((_ERROR++))
    fi
  done

  echo
  local _FAILS="${_FAIL[@]}"
  (( _ERROR == $# )) && echo -e "[\e[1;91mERROR\e[0m] No valid files specified for extraction." && return 1
  (( ${#_FAIL[@]} )) && echo -e "[\e[1;93mWARNING\e[0m] Errors were encountered trying to extract the following file(s):\n" "[ \e[94m${_FAILS// /, }\e[0m ]\n"
  (( ${#_FAIL[@]} + _ERROR == $# )) && return 1
  echo -e "\e[1;92mExtraction complete! \e[31m♥\e[0m"
}

# === Print Color Scheme ===
palette() {
  for i in {0..15} ; do
    printf "\x1b[48;5;${i}m  %8d  \x1b[0m" "$i"
    (( ($i + 1) % 8 == 0 )) && echo
  done
}

full-palette() {
  for i in {0..255} ; do
    printf "\x1b[48;5;${i}m  %3d  \x1b[0m" "$i"
    (( ($i + 1) % 8 == 0 )) && echo
  done
}
