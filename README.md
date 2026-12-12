# dotfiles

Linux dotfiles managed with GNU Stow (Requires 2.4.1+).

## Tools

These are the main tools whose configurations is tracked in this repository.

- bat
- fastfetch
- fuzzel
- gh (Github-Cli)
- git
- ghostty
- kitty
- lazydocker
- lazygit
- niri
- neovim
- xkb
- yazi
- zsh

## Installation

After all the [dependencies](#dependencies) have been installed. Run `Stow` for the tools to be configured

```bash
stow bat fastfetch fuzzel gh git kitty lazydocker lazygit niri nvim quickshell xkb yazi zsh
```

Usage of either `ghostty` or `kitty` according to the choice of terminal.

## Dependencies

### Window Manager

- niri

### Terminal

Either one of the below is required as a terminal emulator:

- ghostty
- kitty

### Editor

- vim
- neovim
- tree-sitter

### VCS

- git
- github-cli
- lazygit

### Docker

- lazydocker
- dockerfmt

### Shell

- zsh
- zoxide
- starship
- bat
- eza
- ripgrep
- fzf
- fd
- moor

### Clipboard

- wl-clipboard
- cliphist

### Utilities

- gcc
- glib
- firefox
- yazi
- stow
- fuzzel
- fastfetch

### Languages

#### Go

- go
- gotools
- golangci-lint
- gopls

#### Lua

- lua-language-server
- stylua

#### Python

- python3
- ruff
- pyright

#### Rust

- cargo
- clippy
- rustc
- rust-analyzer
- rustfmt

### QML

- quickshell
- qt6.qtdeclarative
- qt6.qtlanguageserver

#### Typescript and Javascript

- typescript
- nodejs
- pnpm
- prettierd
- eslint_d

#### Other languages

- nixfmt
- taplo
- shfmt

## Stow

The `.stowrc` file has three flags.

- "--target=~": This sets the target for the symlinks to be "$HOME", therefore, dotfiles end up in "$HOME/.config"
- "--dotfiles": This is a new feature where naming a file or a folder prefixed with "dot-" is symlinked as "."
- "--no-folding": This creates real file symlinks, instead of directory symlinks. This is O(N) instead of O(1) but it overcomes a Stow's bug of not recognizing nested "dot-" files because of real directory symlinks.
