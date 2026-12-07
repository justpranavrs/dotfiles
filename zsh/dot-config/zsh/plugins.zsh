#!/usr/bin/env zsh

# ~/.config/zsh/plugins.zsh

# Plugins

ZPLUGINDIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/plugins"
mkdir -p "$ZPLUGINDIR"

# Check if git is installed
if ! command -v git >/dev/null 2>&1; then
  print -u2 "git is not installed. install git to enable plugins"
  return 1
fi

# Install a new plugin
_zplugin_load() {
  local plugin_path="${ZPLUGINDIR}/${2}"
  if [[ ! -d "$plugin_path" ]]; then
    print -P "%F{green}installing ${2}...%f"
    git clone --depth=1 "https://github.com/${1}/${2}" "$plugin_path" \
      || { print -P -u2 "%F{red}ERROR: failed to install ${2}%f" >&2; return 1; }
  fi
    source "${plugin_path}/${2}.plugin.zsh"
}

# Update all existing plugins
zplugin-update() {
  local dir
  for dir in "${ZPLUGINDIR}"/*/(N); do
    print -P "%F{yellow}updating ${dir:t}...%f"
    git -C "$dir" pull --ff-only
  done
}

_zplugin_load zsh-users zsh-autosuggestions
_zplugin_load zsh-users zsh-history-substring-search
_zplugin_load zdharma-continuum fast-syntax-highlighting

