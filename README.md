# dotfiles
Linux dotfiles managed with GNU Stow (Requires 2.4.1+).

## Tools
- bat # A modern replacement for "cat"
- gh (Github-Cli)
- git
- ghostty # A Terminal Emulator
- zsh # ZShell

## Prerequisites
- bat
- eza # A modern replacement for "ls"
- fzf # Fuzzy finder
- gh
- git
- ghostty 
- moor # Pager
- ripgrep # A modern replacement for "grep".
- starship # Prompt theming for zsh
- stow # symlink manager
- zoxide # A faster "cd" command
- zsh

## Stow
The `.stowrc` file has three flags.
- "--target=~": This sets the target for the symlinks to be "$HOME", therefore, dotfiles end up in "$HOME/.config"
- "--dotfiles": This is a new feature where naming a file or a folder prefixed with "dot-" is symlinked as "."
- "--no-folding": This creates real file symlinks, instead of directory symlinks. This is O(N) instead of O(1) but it overcomes
a Stow's bug of not recognizing nested "dot-" files because of real directory symlinks.

