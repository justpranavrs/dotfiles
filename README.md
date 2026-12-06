# dotfiles

Linux dotfiles managed with GNU Stow (Requires 2.4.1+).

## Tools

- bat
- gh (Github-Cli)
- git
- ghostty
- lazygit
- neovim
- yazi
- zsh

## Prerequisites

- git
- github-cli
- lazygit

- gcc
- glib
- lazydocker
- firefox
- yazi
- stow

- zsh
- zoxide
- starship
- bat
- eza
- ripgrep
- fzf
- fd
- moor

- ghostty

- vim
- neovim
- tree-sitter

- go
- gotools
- golangci-lint
- gopls

- lua-language-server
- stylua

- python3
- ruff

- clippy
- rust-analyzer
- rustfmt

- dockerfmt

- typescript
- nodejs
- pnpm
- prettierd
- eslint_d

- nixfmt
- taplo
- shfmt

## Stow

The `.stowrc` file has three flags.

- "--target=~": This sets the target for the symlinks to be "$HOME", therefore, dotfiles end up in "$HOME/.config"
- "--dotfiles": This is a new feature where naming a file or a folder prefixed with "dot-" is symlinked as "."
- "--no-folding": This creates real file symlinks, instead of directory symlinks. This is O(N) instead of O(1) but it overcomes a Stow's bug of not recognizing nested "dot-" files because of real directory symlinks.
