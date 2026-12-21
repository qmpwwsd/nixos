{ pkgs, ... }:

{
  imports = [
    ./asdf
    ./dunst
    ./hyprland
    ./packages
    ./waybar
    ./flameshot.nix
  ];

  # Config-only apps: ~/.config/<app> -> hosts/dws/<app>/config
  dotfiles.host = [
    "grimblast"
    "rofi"
    "scripts"
  ];

  # Desktop session tools. waybar, hypridle, hyprpolkitagent, awww and cliphist
  # come from their home-manager modules; the portals from NixOS.
  home.packages = with pkgs; [
    awww # `awww img` is used by the wallpaper script
    bibata-cursors
    brightnessctl
    grimblast
    hyprpicker
    hyprutils
    libnotify
    playerctl
    wl-clipboard
    xdg-utils

    rofi
    rofi-bluetooth
    rofi-calc
    rofi-emoji
    rofi-power-menu
    rofi-pulse-select
    rofi-screenshot
    rofi-vpn
  ];
}
