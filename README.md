# dotfiles

Personal macOS dotfiles and bootstrap script.

## Install

```sh
git clone git@github.com:alexandre-bordiere/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./setup.sh
```

## Structure

```text
.
├── .aliases/     # Zsh aliases (auto-loaded by .zshrc)
├── .bin/         # Custom scripts added to $PATH
├── .zsh/         # Zsh options and keybindings (auto-loaded by .zshrc)
├── .gitconfig    # Git configuration
├── .zshrc        # Zsh configuration
└── setup.sh      # Idempotent setup script
```
