{ config, lib, ... }:

# Lock screen in the desktop palette: the current wallpaper (set by the rofi
# wallpaper menu), darkened and blurred, a clock, and a password field framed
# like a focused window (cyan-to-green gradient).
let
  p = import ../theme/tokyo-night.nix;
  hex = lib.removePrefix "#";
  rgb = c: "rgb(${hex c})";
  rgba = c: alpha: "rgba(${hex c}${alpha})";

  # Kept up to date by rofi/config/scripts/rofi-wallpaper
  wallpaper = "${config.home.homeDirectory}/.cache/wallpaper/current";
  fallbackWallpaper = "${config.home.homeDirectory}/nixos/wallpapers/749693.jpg";

  font = "JetBrains Mono";
  label =
    attrs:
    {
      font_family = font;
      halign = "center";
      valign = "center";
    }
    // attrs;
in
{
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        grace = 0;
        ignore_empty_input = true;
      };

      animations = {
        enabled = true;
        animation = [
          "fadeIn, 1, 4, default"
          "fadeOut, 1, 4, default"
          "inputFieldDots, 1, 2, default"
        ];
      };

      background = {
        path = wallpaper;
        color = rgb p.base; # if the image is missing
        blur_passes = 3;
        blur_size = 6;
        brightness = 0.55;
        contrast = 0.9;
        vibrancy = 0.15;
      };

      label = [
        # Time
        (label {
          text = ''cmd[update:1000] date +"%-I:%M"'';
          color = rgb p.text;
          font_size = 110;
          font_family = "${font} ExtraBold";
          position = "0, 220";
          shadow_passes = 2;
          shadow_size = 4;
        })
        # Date
        (label {
          text = ''cmd[update:60000] date +"%A, %-d %B"'';
          color = rgb p.subtle;
          font_size = 22;
          position = "0, 110";
        })
        # Greeting
        (label {
          text = "Hi, $USER";
          color = rgb p.accent;
          font_size = 16;
          position = "0, -10";
        })
        # Keyboard layout, under the password field
        (label {
          text = "  $LAYOUT";
          color = rgb p.muted;
          font_size = 12;
          position = "0, -160";
        })
      ];

      input-field = {
        size = "320, 56";
        position = "0, -85";
        halign = "center";
        valign = "center";
        rounding = 12;
        outline_thickness = 2;
        outer_color = "${rgba p.accent "ee"} ${rgba p.accent2 "ee"} 45deg";
        inner_color = rgba p.surface "cc";
        font_color = rgb p.text;
        font_family = font;
        dots_size = 0.25;
        dots_spacing = 0.3;
        dots_center = true;
        fade_on_empty = false;
        placeholder_text = ''<span foreground="${p.muted}">Password</span>'';
        fail_text = ''<span foreground="${p.red}">$FAIL ($ATTEMPTS)</span>'';
        check_color = "${rgba p.yellow "ee"} ${rgba p.orange "ee"} 45deg";
        fail_color = rgba p.red "ee";
        capslock_color = rgba p.orange "ee";
        shadow_passes = 2;
        shadow_size = 4;
      };
    };
  };

  # First run: point the lock screen at the default wallpaper until one is
  # picked from the menu.
  home.activation.lockWallpaper = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e ${wallpaper} ]; then
      run mkdir -p "$(dirname ${wallpaper})"
      run ln -sfn ${fallbackWallpaper} ${wallpaper}
    fi
  '';
}
