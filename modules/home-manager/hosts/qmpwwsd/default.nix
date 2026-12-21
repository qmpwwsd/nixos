{ pkgs, ... }:

{
  # Config-only apps: ~/.config/<app> -> hosts/qmpwwsd/<app>/config
  dotfiles.host = [
    "aerospace"
    "sketchybar"
  ];

  home.packages = with pkgs; [
    aerospace
    jankyborders
    sketchybar
  ];
}
