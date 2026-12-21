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
    "rofi"
    "scripts"
  ];

  # Desktop session tools. waybar, hypridle, hyprpolkitagent, awww and cliphist
  # come from their home-manager modules; the portals from NixOS.
  home.packages = with pkgs; [
    awww # `awww img` is used by the wallpaper script
    bibata-cursors
    brightnessctl
    grimblast # instant screenshots without the flameshot UI
    slurp
    wf-recorder
    hyprpicker
    hyprutils
    libnotify
    playerctl
    wl-clipboard
    xdg-utils

    networkmanagerapplet # nm-connection-editor, opened from the Wi-Fi menu and waybar
    libqalculate # qalc, used by the launcher's calculator tab
    # Menus live in rofi/config/scripts; calc and emoji are the launcher's extra tabs
    (rofi.override {
      plugins = [
        rofi-calc
        rofi-emoji
      ];
    })
  ];
}
