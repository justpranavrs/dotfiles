# ~/.config/zsh/aliases.zsh

# Aliases

# git
if command -v git >/dev/null 2>&1; then
  alias gst="git status -s"
  alias glo="git lo"
  alias gc="git commit"
  alias gcm="git commit -m"
  alias gp="git push"
  alias gpf="git push --force-with-lease"
  alias gl="git pull"
  alias ga="git add"
  alias gaa="git add --all"
  alias gd="git diff"
  alias gdh="git diff HEAD"
  alias grv="git remote -v"
fi

# eza
if command -v eza >/dev/null 2>&1; then
  alias ls="eza --icons=auto"
  alias ll="eza -lh --icons --git"
  alias la="eza -lah --icons --git"
  alias lt="eza --tree --icons=auto --level=5"
  
  compdef eza=ls
fi

# bat
if command -v bat >/dev/null 2>&1; then
  alias cat="bat"
fi

# ripgrep
if command -v rg >/dev/null 2>&1; then
  alias grep="rg --color=auto -n"
fi

