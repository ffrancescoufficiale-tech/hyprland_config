# 🐧 Arch Hyprland Dotfiles

A modular, organized, and version-controlled environment for **Arch Linux**. This setup is tailored for **C++ Development** and **Cybersecurity** workflows, featuring a dynamic aesthetic driven by `wallust`.

## 🚀 Key Features
- **Window Manager:** [Hyprland](https://hyprland.org/) (Wayland-based)
- **Dynamic Theming:** Powered by `wallust` (auto-generates color schemes from wallpapers)
- **Status Bar:** Waybar with integrated theme-switching scripts
- **Terminal Suite:** Kitty / Alacritty with the Starship cross-shell prompt
- **Dev Environment:** Synced configurations for VS Code and JetBrains IDEs

## 📁 Repository Structure
This repo uses [GNU Stow](https://www.gnu.org/software/stow/) for symlink management:

- `hyprland/`: Core WM configuration, including `hyprlock` and `hypridle`.
- `appearance/`: Wallust configs, color templates, and wallpaper-switching scripts.
- `terminals/`: Configurations for Kitty, Alacritty, and Starship.
- `dev/`: Development tool settings (VS Code, Arduino IDE, etc.).
- `shell/`: Shell-specific configs like `.zshrc`.
- `tools/`: Security and utility tools (Wireshark, Neofetch, OBS).

## 🛠️ Installation
To deploy these configurations on a new system:

1. **Clone the repository:**
   git clone [https://github.com/ffrancescoufficiale-tech/hyprland_config.git](https://github.com/ffrancescoufficiale-tech/hyprland_config.git) ~/dotfiles

2. Install GNU stow 
   sudo pacman -S stow

3. Adopt modules:
   cd ~/dotfiles
   stow -R hyprland appearence terminals dev zsh
