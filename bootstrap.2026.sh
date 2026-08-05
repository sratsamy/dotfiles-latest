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

echo
echo "Run the following to complete herdr configuration: "
echo "npx skills add herdrdev/herdr --skill herdr -g"
