# ── History ──────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_IGNORE_SPACE

# ── Completion (must come before the plugins) ────────
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# ── Keybindings ──────────────────────────────────────
# Up/Down: search history for commands starting with what is already typed
bindkey '^[[A' history-beginning-search-backward
bindkey '^[OA' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
bindkey '^[OB' history-beginning-search-forward

# ── Environment ──────────────────────────────────────
export BAT_THEME="OneHalfDark"
export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'

# ── Aliases ──────────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --git --group-directories-first --time-style=relative'
alias lt='eza --tree --level=2 --icons'
alias tree='eza --tree --icons'
alias cat='bat'
alias lg='lazygit'
alias gc='git clone'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias c='clear'
alias ff='fastfetch'
alias reload='exec zsh'
alias up='brewup && miseup'

# ── Plugins / Tools ──────────────────────────────────
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
eval "$(starship init zsh)"   # prompt
eval "$(mise activate zsh)"   # tool version manager

# ── Functions ────────────────────────────────────────
# Update Homebrew, show outdated packages, ask before upgrading, then clean up
brewup() {
  brew update || return
  local outdated
  outdated=$(brew outdated)
  if [[ -z $outdated ]]; then
    echo "Everything is up to date."
  else
    echo "$outdated"
    read -q "REPLY?Run upgrade? [y/N] " || { echo; return; }
    echo
    brew upgrade || return
  fi
  brew autoremove
  brew cleanup
}

# Show outdated mise tools, ask before upgrading, then remove unused versions
miseup() {
  local outdated
  outdated=$(mise outdated 2>/dev/null)
  if [[ -z $outdated ]]; then
    echo "All mise tools are up to date."
  else
    echo "$outdated"
    read -q "REPLY?Run upgrade? [y/N] " || { echo; return; }
    echo
    mise upgrade || return
  fi
  mise prune -y
}

source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
