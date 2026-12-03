# Keep PATH free of duplicates (tmux starts a login shell per pane)
typeset -U path

# Homebrew (sets HOMEBREW_PREFIX, PATH, MANPATH, ...)
for _brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [[ -x $_brew ]] && { eval "$($_brew shellenv)"; break; }
done
unset _brew

# Prefer GNU coreutils over BSD versions (note: macOS-only flags like `stat -f` won't work)
[[ -d $HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin ]] &&
    path=("$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin" $path)
