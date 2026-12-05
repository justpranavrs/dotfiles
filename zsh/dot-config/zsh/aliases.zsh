# ~/.config/zsh/aliases.zsh

# Aliases

# hibernate
alias hibernate="systemctl hibernate"

# nvim
if command -v nvim >/dev/null 2>&1; then
  alias nv="nvim"
  alias vi="nvim"
  alias vim="nvim"
fi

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
  alias gau="git add --update"
  alias gd="git diff"
  alias gdh="git diff HEAD"
  alias grv="git remote -v"
fi

# docker compose
if command -v docker-compose >/dev/null 2>&1; then
  alias dcm="docker compose"
  alias dcu="docker compose up -d"
  alias dcd="docker compose down"
fi

# docker
if command -v docker >/dev/null 2>&1; then
  alias dlo="docker logs -f"
  alias dps="docker ps"
  alias dstp="docker stop"
  alias drm="docker rm"
  alias drmf="docker rm -f"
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

