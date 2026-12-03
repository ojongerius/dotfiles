# Homebrew (sets HOMEBREW_PREFIX, PATH, MANPATH, ...)
eval "$(/opt/homebrew/bin/brew shellenv)"

# Prefer GNU coreutils over BSD versions
PATH="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$PATH"
