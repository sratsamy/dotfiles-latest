#!/bin/bash

brew install --cask wezterm
brew install zsh-autosuggestions
brew install zsh-syntax-highlighting
source ~/.zshrc
brew install eza
brew install zoxide

# starship
echo "Installing starship"
curl -sS https://starship.rs/install.sh | sh

# herdr
echo "Installing herdr"
curl -fsSL https://herdr.dev/install.sh | sh

herdr integration install claude

# config directory
mkdir -p ~/.config/wezterm

# symbolic links
ln -s ~/code/dotfiles-latest ~/.dotfiles
ln -s ~/.dotfiles/tmux/tmux.conf.sh ~/.tmux.conf
ln -s ~/.dotfiles/starship/starship.toml ~/.config/starship.toml

# link entire directory
ln -s ~/.dotfiles/nvim ~/.config/nvim
ln -s ~/.dotfiles/wezterm ~/.config/wezterm
ln -s ~/.dotfiles/herdr ~/.config/herdr
ln -s ~/.dotfiles/amethyst ~/.config/amethyst

# amethyst window manager (replaces aerospace)
# custom layouts are only read from Application Support, not XDG, and the
# Layouts dir itself must be a REAL directory -- amethyst silently ignores a
# symlinked Layouts dir, so symlink the individual .js files into it
brew install --cask amethyst
mkdir -p ~/Library/Application\ Support/Amethyst/Layouts
ln -s ~/.dotfiles/amethyst/layouts/accordion.js ~/Library/Application\ Support/Amethyst/Layouts/accordion.js
defaults write com.amethyst.Amethyst disable-dotfile-conflict-warning -bool true

echo
echo "Run the following to complete herdr configuration: "
echo "npx skills add herdrdev/herdr --skill herdr -g"
