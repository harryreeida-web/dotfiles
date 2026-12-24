# =====================================================================
# INITIALIZATION
# =====================================================================

# === Profiling Zsh Startup ===
[[ "$ZPROF" == 1 ]] && zmodload zsh/zprof

# === Interactivity check ===
[[ $- != *i* ]] && return

# === Clean Up ===
[[ -d $ZCACHEDIR ]] || mkdir -p "$ZCACHEDIR"

# =====================================================================
# GENERAL
# =====================================================================

setopt AUTO_CD AUTO_PUSHD PUSHD_MINUS CORRECT EXTENDED_GLOB INTERACTIVE_COMMENTS RM_STAR_WAIT
unsetopt BEEP PUSHD_IGNORE_DUPS FLOW_CONTROL HIST_VERIFY HIST_NO_STORE
unalias run-help 2>/dev/null
autoload -Uz run-help add-zsh-hook compinit edit-command-line zmv up-line-or-beginning-search down-line-or-beginning-search
zmodload zsh/stat zsh/datetime zsh/zle
zle -N edit-command-line
SPROMPT="Posting cringe I see. Wanna change '%U%F{red}%R%u%f' to '%U%F{blue}%r%f%u'? %F{yellow}ฅ^•ﻌ•^ฅ ~[%fnyae%F{yellow}]%f: "
#
# =====================================================================
# TAB COMPLETION (COMPINIT)
# =====================================================================

# === Compdump Configuration ===
[[ -s "$ZCOMPDUMP"(#qN.m-1) ]] && compinit -C -d "$ZCOMPDUMP" || compinit -d "$ZCOMPDUMP"
_comp_options+=(globdots)

# === Set Options ===
setopt ALWAYS_TO_END
zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%B%F{yellow}-- %d --%b%f'
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=01;31=01;33'
zstyle ':completion:*:*:kill:*:processes' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
zstyle ':completion:*:*:kill:*' insert-ids single
zstyle ':completion:*:cd:*' ignore-parents parent pwd
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path $ZCOMPCACHE

# === Fzf-Tab Completion ===
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' fzf-flags --color=fg:1,fg+:2 --bind=tab:accept
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -vF --color --group-directories-first $realpath'
zstyle ':fzf-tab:complete:ls:*' fzf-preview 'ls -vF --color --group-directories-first $realpath'
zstyle ':fzf-tab:complete:(-command-|-parameter-|-brace-parameter-|export|unset|expand):*' fzf-preview 'echo ${(P)word}'
zstyle ':completion:*:*:*:*:processes' command "ps -u $USER -o pid,user,comm -w -w"
zstyle ':fzf-tab:complete:(kill|ps):argument-rest' fzf-preview '[[ $group == "[process ID]" ]] && ps --pid=$word -o cmd --no-headers -w -w'
zstyle ':fzf-tab:complete:(kill|ps):argument-rest' fzf-flags --preview-window=down:3:wrap
zstyle ':completion:*:git-checkout:*' sort false
zstyle ':fzf-tab:complete:git-(add|diff|restore):*' fzf-preview \
  'git diff $word | delta'
zstyle ':fzf-tab:complete:git-log:*' fzf-preview \
  'git log --color=always $word'
zstyle ':fzf-tab:complete:git-help:*' fzf-preview \
  'git help $word | bat -plman --color=always'
zstyle ':fzf-tab:complete:git-show:*' fzf-preview \
  'case "$group" in
    "commit tag") git show --color=always $word ;;
               *) git show --color=always $word | delta ;;
  esac'
zstyle ':fzf-tab:complete:git-checkout:*' fzf-preview \
  'case "$group" in
    "recent commit object name") git show --color=always $word | delta ;;
                "modified file") git diff $word | delta ;;
                              *) git log --color=always $word ;;
  esac'

# =====================================================================
# PLUGINS
# =====================================================================
eval "$(starship init zsh)"
eval "$(direnv hook zsh)"
source <(fzf --zsh)
source ${ZDOTDIR}/.antidote.zsh


# =====================================================================
# KEYBINDS
# =====================================================================

bindkey -v    # vi mode
export KEYTIMEOUT=20

# === Make Bindable ===
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# === General Bindings ===
bindkey -M viins '^R' history-incremental-search-backward
bindkey -M vicmd '^R' history-incremental-search-backward
bindkey -M vicmd 'U' redo
bindkey -M viins ' ' magic-space
bindkey "^[[A" up-line-or-beginning-search
bindkey "^[[B" down-line-or-beginning-search
bindkey -M vicmd 'k' up-line-or-beginning-search
bindkey -M vicmd 'j' down-line-or-beginning-search
bindkey -s '^o' '^uyazicd\n'
bindkey -M vicmd -s '^o' 'GA^uyazicd\n'

# =====================================================================
# ALIASES
# =====================================================================

# === Useful ===
alias shrc='${EDITOR} "${ZDOTDIR}/.zshrc"'
alias loadsh='source "${ZDOTDIR}/.zshrc"'
alias _zprof='export ZPROF=1; time zsh -i -c exit; unset ZPROF'
#global
alias -g CP='| wl-copy'
alias -g B='| bat -pp -l conf'
alias -g H='-h | bat -pl help'
alias -g HELP='--help | bat -pl help'

# === Set Default Flags/Options ===
alias ls='ls -vF --color=auto --group-directories-first --hyperlink=auto'
alias lsa='ls -A'
alias fastfetch='fastfetch --logo small --disable-linewrap --config examples/26'
alias grep='grep -C1 -i --color=auto --group-separator="*===========================/ ₍˄·͈༝·͈˄₎◞ /===========================*"'
alias bat='bat --theme="ansi"'
alias info="info --vi-keys -v link-style=blue,underline -v active-link-style=cyan,underline,bold -v match-style=bgyellow,black"
alias zmv='zmv -i -W'

# === Directory Navigation ===
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# === History ===
setopt HIST_IGNORE_ALL_DUPS EXTENDED_HISTORY HIST_IGNORE_SPACE HIST_FIND_NO_DUPS SHARE_HISTORY
export HISTFILE="${XDG_STATE_HOME}/zsh/history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"
export HISTSIZE=10000 SAVEHIST=10000
export HISTSIZE=10000
export SAVEHIST=10000


# =====================================================================
# CUSTOM FUNCTIONS
# =====================================================================

# === Mkdir/Cd Combo ===
cmkdir() { mkdir $1 && cd $1 }

# === CD With Yazi (bound to CTRL+O) ===
yazicd() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  command yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
  command rm -f -- "$tmp"
}

# === Ez Extractions ===
extract() {
  [[ "$1" == (--help|-h|help) || -z "$1" ]] && {
    print -Pl "[%B%F{14}extract%b%f]: Universal archive extractor (supports multiple files)."\
              "Usage: extract <archive> [archive...]"
    return 0 }

  local -a _FAIL
  local -i _ERROR

  _ex-report() {
    { command "$@" && print -P "[%F{2}OK%f] $2 extracted succesfully!" } ||
    { print -P "[%F{1}ERROR%f] Failed to extract $2." && _FAIL+=( "$2" ) }
  }

  for file in "$@"; do
    if [[ -f "$file" ]] ; then
      print -P "%F{14}Extracting%f '%F{13}%U$file%u%f'%F{14}...%f"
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
        *.Z)       _ex-report "uncompress" "$file" ;;
        *.rar)     _ex-report "unrar x" "$file"    ;;
        *.7z)      _ex-report "7z x" "$file"       ;;
        *.obt)     _ex-report "tar -xzf" "$file" "--directory=${HOME}/.themes/" && print -P " %F{8}(.obt file extracted to ${HOME}/.theme/)%f" ;;
        *)         print -P "[%F{1}ERROR%f] '%F{13}%U$file%u%f' cannot be extracted via extract()." && ((_ERROR++)) ;;
      esac
    else
      print -P "[%F{1}ERROR%f] '%F{13}%U$file%u%f' is not a valid file path." && ((_ERROR++))
    fi
  done

  print
  (( _ERROR == $# )) && print -P "[%B%F{9}ERROR%b%f] No valid files specified for extraction." && return 1
  (( ${#_FAIL} )) && print -Pl "[%B%F{11}WARNING%b%f] Errors were encountered trying to extract the following file(s):" "[ %F{12}${(j:, :)_FAIL}%f ]"
  (( ${#_FAIL} + _ERROR == $# )) && return 1
  print -P "%B%F{10}Extraction complete! %F{1}♥%b%f"
}

# === Print Color Scheme ===
palette() {
  for c in {0..15}; do
    printf "\e[48;5;%dm%8d\e[0m " "$c" "$c"
    [[ $c == (7|15) ]] && print
  done
}

full-palette() {
  for i in {0..255} ; do
    printf "\x1b[48;5;${i}m  %3d  \x1b[0m" "$i"
    (( ($i + 1) % 8 == 0 )) && print
  done
}

# === EZ Git Shortcuts ===
#the commands
ez_gitcommit() {
  BUFFER="git add .
git commit -m \"\""
  CURSOR=25
}
ez_gitpush() {
  BUFFER="git add .
git commit -m \"\"
git push"
  CURSOR=25
}
#make em widgets
zle -N ez_gitcommit
zle -N ez_gitpush
#bind em
bindkey -r '^G'
bindkey '^Gc' ez_gitcommit
bindkey '^Gp' ez_gitpush

# =====================================================================
# FINIALIZATION
# =====================================================================

[[ "$ZPROF" == 1 ]] && zprof

true #make that arrow nice and green
