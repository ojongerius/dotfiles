# Directory of this file in the dotfiles repo (resolves the ~/.zshrc symlink)
ZSH_DOTFILES="${${(%):-%x}:A:h}"

# Keep PATH/fpath free of duplicates (e.g. nested login shells in tmux)
typeset -U path fpath

# Homebrew env normally comes from .zprofile; set it up for non-login shells too
if [[ -z $HOMEBREW_PREFIX ]]; then
    for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        [[ -x $_brew ]] && { eval "$($_brew shellenv)"; break; }
    done
    unset _brew
fi

# Don't copy extended attributes into tarballs
export COPYFILE_DISABLE=1

# --- History ---
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY          # Share history across open tabs
setopt HIST_IGNORE_DUPS       # Don't record duplicate commands
setopt HIST_IGNORE_SPACE      # Prefix command with space to keep it out of history

# --- Plugins (antidote) ---
# Load before compinit so plugin completions (zsh-completions) are on fpath
if [[ -r $HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh ]]; then
    source "$HOMEBREW_PREFIX/opt/antidote/share/antidote/antidote.zsh"
    antidote load  # reads ~/.zsh_plugins.txt, caches to ~/.zsh_plugins.zsh
fi

# --- Functions ---
fpath=("$ZSH_DOTFILES/functions" $fpath)
autoload -Uz "$ZSH_DOTFILES"/functions/*(N:t)

# --- Completions ---
# Only rebuild the completion dump once a day
autoload -Uz compinit
() {
    setopt local_options extended_glob
    if [[ ! -e ~/.zcompdump || -n ~/.zcompdump(#qN.mh+24) ]]; then
        compinit
        touch ~/.zcompdump  # compinit only rewrites the dump when fpath changed
    else
        compinit -C
    fi
}
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # Case-insensitive tab completion

# --- Tools ---
command -v fzf    >/dev/null && eval "$(fzf --zsh)"            # Ctrl+R fuzzy history search
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"      # 'z' to jump to frequent folders
command -v fnm    >/dev/null && eval "$(fnm env --use-on-cd --shell zsh)"

# --- Aliases ---
alias assume=". assume"
alias webstorm="open -na WebStorm"

# Show us a fortune
command -v fortune >/dev/null && fortune

# Private/machine-specific config not in this repository
[[ -f ~/.extra.zsh ]] && source ~/.extra.zsh

# --- Starship prompt (keep at the bottom) ---
command -v starship >/dev/null && eval "$(starship init zsh)"
