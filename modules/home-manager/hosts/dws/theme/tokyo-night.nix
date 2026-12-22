# The desktop palette: Tokyo Night (night) with Hyprland's window-border
# accents. The only place these colours are written: Nix modules import this
# file, and theme/default.nix generates it for rofi, waybar, the rofi scripts
# and Hyprland. Change a colour here and rebuild.
{
  base = "#1a1b26";
  mantle = "#16161e";
  surface = "#24283b";
  overlay = "#2f354f";
  border = "#3b4261";

  muted = "#565f89";
  subtle = "#a9b1d6";
  text = "#c0caf5";

  blue = "#7aa2f7";
  cyan = "#7dcfff";
  green = "#9ece6a";
  yellow = "#e0af68";
  orange = "#ff9e64";
  red = "#f7768e";
  magenta = "#bb9af7";

  accent = "#33ccff"; # active border, gradient start (hyprland/lua/30-look.lua)
  accent2 = "#00ff99"; # active border, gradient end
  inactive = "#595959"; # inactive border
}
