#!/bin/bash
#################################################################
# Script to make installing my desktop setup to my laptop easier#
#################################################################

set -e

echo "Installing dotfiles..."

# Install AUR helper if not present
if ! command -v yay &> /dev/null; then
    echo "Installing yay..."
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay && makepkg -si --noconfirm
    cd -
fi

# Install packages
echo "Installing packages..."
sudo pacman -S --needed --noconfirm $(cat packages/explicit.txt)
yay -S --needed --noconfirm $(cat packages/aur.txt)

# Create config directories
mkdir -p ~/.config ~/.local/bin

# Deploy configs
echo "Deploying configs..."
cp -r config/* ~/.config/
cp -r local/* ~/.local/ 2>/dev/null || true

# Copy shell configs if they exist
cp .bashrc ~/ 2>/dev/null || true
cp .zshrc ~/ 2>/dev/null || true

echo "Installation complete!"
echo "Log out and back in"
