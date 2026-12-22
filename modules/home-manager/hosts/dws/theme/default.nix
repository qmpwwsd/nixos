# One palette for the desktop: tokyo-night.nix is the only place colours are
# written. Nix consumers (dunst, hyprlock, flameshot, waybar, Caelestia) import
# it; live-edited configs read the files generated here (formats.nix).
#
#   ~/.config/theme/palette.rasi  rofi       (@import in rofi/config/themes/palette.rasi)
#   ~/.config/theme/palette.css   GTK CSS    (waybar inlines the same text)
#   ~/.config/theme/palette.sh    shell      (sourced by the rofi scripts)
#   ~/.config/hypr/palette.lua    Hyprland   (require("palette") in lua/30-look.lua)
{ lib, ... }:

let
  formats = import ./formats.nix { inherit lib; };
in
{
  xdg.configFile = {
    "theme/palette.rasi".text = formats.rasi;
    "theme/palette.css".text = formats.css;
    "theme/palette.sh".text = formats.sh;
  };

  wayland.windowManager.hyprland.extraLuaFiles.palette = {
    autoLoad = false; # helper, required by the others
    content = formats.lua;
  };
}
