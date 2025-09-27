# OmarchyDots

My personal dotfiles and configuration files for Arch Linux.

## Contents

- **Shell configs**: `.bashrc`, `.zshrc`
- **Git config**: `.gitconfig`
- **Terminal emulators**: Alacritty, Kitty
- **Window manager**: Hyprland configs
- **System monitoring**: btop
- **Text editor**: Neovim configs
- **Utilities**: lazygit, fastfetch, mako (notifications), waybar, fish shell
- **Scripts**: Various utility scripts in `scripts/` directory

## Installation

Clone this repository and symlink the files you need:

```bash
git clone https://github.com/RussellPetty/OmarchyDots.git
cd OmarchyDots

# Example: Link bashrc
ln -sf $(pwd)/.bashrc ~/.bashrc

# Example: Link config directories
ln -sf $(pwd)/.config/nvim ~/.config/nvim
```