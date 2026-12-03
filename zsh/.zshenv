# ~/.zshenv

# XDG base directories
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export ZDOTDIR="${ZDOTDIR:-$XDG_CONFIG_HOME/zsh}"

# Editors
export EDITOR="nvim"
export VISUAL="$EDITOR"

# Pager
export PAGER="moor"
export MANPAGER="$PAGER"

# GPG
export GPG_TTY=$TTY

# Personal Binaries
export PATH="$HOME/.local/bin:$PATH"

# Prompt Config
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

