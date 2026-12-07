#!/usr/bin/env zsh

# ~/.local/bin/fuzzel/menu.zsh

set -eu

# Menu
MENU="Session
About"

# Get the selected value and launch fuzzel
count=$(printf '%s' "$MENU" | wc -l)
selected="$(printf '%s\n' $MENU | fuzzel --dmenu --lines="$count")"

# If nothing was selected, exit.
[ -n "$selected" ] || exit 0

# Actions for each value
case "$selected" in
Session) exec ~/.local/bin/fuzzel/session.zsh ;;
About) exec ghostty -e fastfetch ;;
esac
