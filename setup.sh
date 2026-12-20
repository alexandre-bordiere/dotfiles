#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_DIR="${ZSH:-$HOME/.oh-my-zsh}"

CASKS=(
  font-jetbrains-mono
  ghostty
  tableplus
  visual-studio-code
)

FORMULAE=(
  bun
  eza
  gh
  node
)

log() {
  printf "==> %s\n" "$1"
}

install_homebrew() {
  if command -v brew >/dev/null 2>&1; then
    log "Homebrew is already installed"
  elif [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
    log "Homebrew is already installed"
  else
    log "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
}

install_oh_my_zsh() {
  if [ -d "$ZSH_DIR" ]; then
    log "Oh My Zsh is already installed"
  else
    log "Installing Oh My Zsh..."
    CHSH=no KEEP_ZSHRC=yes RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
  fi

  install_zsh_plugin "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions.git"
  install_zsh_plugin "zsh-syntax-highlighting" "https://github.com/zsh-users/zsh-syntax-highlighting.git"
}

install_packages() {
  log "Installing Homebrew formulae..."
  brew install "${FORMULAE[@]}"

  log "Installing Homebrew casks..."
  brew install --cask "${CASKS[@]}"
}

install_zsh_plugin() {
  local name="$1"
  local repo="$2"
  local target="$HOME/.oh-my-zsh/custom/plugins/$name"

  if [ -d "$target" ]; then
    log "Oh My Zsh plugin '$name' is already installed"
  else
    log "Installing Oh My Zsh plugin '$name'..."
    git clone "$repo" "$target"
  fi
}

link_file() {
  local src="$1"
  local dest="$2"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    log "Symlink '$dest' -> '$src' already exists"
    return
  fi

  log "Linking '$dest' -> '$src'"
  ln -sfn "$src" "$dest"
}

main() {
  install_homebrew
  install_packages
  install_oh_my_zsh

  link_file "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
  link_file "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"

  log "Setup complete!"
}

main "$@"
