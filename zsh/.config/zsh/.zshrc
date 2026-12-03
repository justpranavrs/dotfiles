# ~/.config/zsh/.zshrc

# History
local state_dir="$XDG_STATE_HOME/zsh"
[[ -d "$state_dir" ]] || mkdir -p "$state_dir" 

HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt SHARE_HISTORY # adds after every command
setopt HIST_IGNORE_DUPS # ignore immediate duplicates
setopt HIST_IGNORE_SPACE # ignore prefix or suffix spaces
setopt HIST_EXPIRE_DUPS_FIRST # expire duplicates first
setopt HIST_FIND_NO_DUPS # hides duplicating on searching history

# Shell
setopt AUTOCD # no "cd" required
setopt NOBEEP # remove beeping sound from terminal
setopt NUMERIC_GLOB_SORT # 10 comes after 9 (1 9 10)

# Pager config
export MOOR="--no-linenumbers"

# Completion
autoload -Uz compinit

cache_dir="$XDG_CACHE_HOME/zsh"
[[ -d "$cache_dir" ]] || mkdir -p "$cache_dir"
compinit -d "$cache_dir/zcompdump"
unset cache_dir

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-za-z}' # case insensitive completion

# Zoxide
if command -v zoxide >/dev/null 2>&1; then
  if ! eval "$(zoxide init zsh)"; then
    print -P -u2 "%F{red}failed to initialize zoxide for zsh%f"
  fi
else
  print -P -u2 "%F{red}zoxide is not installed%f"
fi

# Fuzzy finder
if command -v fzf >/dev/null 2>&1; then
  if ! eval "$(fzf --zsh)"; then # 0.48.0+
    print -P -u2 "%F{red}fzf is not updated to 0.48.0+%f"
  fi
else
  print -P -u2 "%F{red}fzf is not installed%f"
fi

# Custom fzf keybinds
bindkey '^R' fzf-file-widget
bindkey '^T' fzf-history-widget

# Aliases
source "$ZDOTDIR/aliases.zsh"

# Plugins
source "$ZDOTDIR/plugins.zsh"

# Prompt
if command -v starship >/dev/null 2>&1; then
  if ! eval "$(starship init zsh)"; then
    print -P -u2 "%F{red}failed to initialize starship for zsh%f"
  fi
else
  print -P -u2 "%F{red}starship is not installed%f"
fi

