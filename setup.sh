#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== iTerm2 + Shell Setup ==="

# Install Oh My Zsh (skip if already installed)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "Oh My Zsh already installed, skipping."
fi

# Install Powerlevel10k theme (skip if already installed)
P10K_DIR="$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
  echo "Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
  echo "Powerlevel10k already installed, skipping."
fi

# Symlink .zshrc
echo "Linking .zshrc..."
[ -f "$HOME/.zshrc" ] && mv "$HOME/.zshrc" "$HOME/.zshrc.backup"
ln -sf "$REPO_DIR/.zshrc" "$HOME/.zshrc"

# Symlink .p10k.zsh
echo "Linking .p10k.zsh..."
[ -f "$HOME/.p10k.zsh" ] && mv "$HOME/.p10k.zsh" "$HOME/.p10k.zsh.backup"
ln -sf "$REPO_DIR/.p10k.zsh" "$HOME/.p10k.zsh"

# Copy iTerm2 preferences
echo "Copying iTerm2 preferences..."
cp "$REPO_DIR/com.googlecode.iterm2.plist" "$HOME/Library/Preferences/com.googlecode.iterm2.plist"

echo ""
echo "=== Done! ==="
echo "Restart iTerm2 for changes to take effect."
echo "If fonts look wrong, install a Nerd Font: https://github.com/romkatv/powerlevel10k#fonts"
