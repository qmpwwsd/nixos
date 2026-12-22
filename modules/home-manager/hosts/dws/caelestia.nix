{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

# Caelestia shell (Quickshell). Always installed; desktop-shell.nix decides
# whether it or Waybar runs. Option and setting names checked against the
# revision pinned in flake.lock (caelestia-dots/shell + caelestia-dots/lib).
let
  home = config.home.homeDirectory;
  palette = import ./theme/tokyo-night.nix;
  hex = c: lib.toUpper (lib.removePrefix "#" c);

  # Colour scheme "hyprland": upstream Tokyo Night with the Hyprland border
  # accents as primary (cyan) and secondary (green); backgrounds, surfaces and
  # text stay Tokyo Night, so it matches rofi, waybar and the terminals.
  upstreamScheme = builtins.readFile "${inputs.caelestia-shell.inputs.caelestia-lib}/src/scheme/data/tokyonight/medium/dark.txt";
  accents = {
    primaryPaletteKeyColour = palette.accent;
    primary = palette.accent;
    onPrimaryContainer = palette.accent;
    primaryFixed = palette.accent;
    primaryFixedDim = "#29a3cc";
    inversePrimary = "#1f7a99";
    secondaryPaletteKeyColour = palette.accent2;
    secondary = palette.accent2;
    onSecondaryContainer = palette.accent2;
    secondaryFixed = palette.accent2;
    secondaryFixedDim = "#00cc7a";
    background = palette.base;
    surfaceDim = palette.mantle;
    outline = palette.muted;
  };
  recolour =
    line:
    let
      kv = lib.splitString " " line;
      key = builtins.head kv;
    in
    if builtins.length kv == 2 && accents ? ${key} then "${key} ${hex accents.${key}}" else line;
  scheme = lib.concatMapStringsSep "\n" recolour (lib.splitString "\n" upstreamScheme);

  sans = "Rubik"; # bundled with the Caelestia package, like its icon font

  cli = config.programs.caelestia.cli.package;

  # caelestia-accents [wallpaper|tokyo|toggle|status|restore]: Caelestia's colours
  # from the current wallpaper (dynamic scheme) or the Tokyo Night scheme
  # "hyprland" (default). The choice is kept and restored when the shell starts.
  # Hyprland borders, rofi and waybar always stay Tokyo Night.
  caelestia-accents = pkgs.writeShellApplication {
    name = "caelestia-accents";
    runtimeInputs = [
      cli
      pkgs.libnotify
      pkgs.coreutils
    ];
    text = builtins.readFile ./caelestia-accents.sh;
  };
in
{
  imports = [ inputs.caelestia-shell.homeManagerModules.default ];

  programs.caelestia = {
    enable = true;
    cli.enable = true;

    # Upstream user service; started by desktop-shell.nix, not at login directly
    systemd = {
      enable = true;
      environment = [ "QS_ICON_THEME=Papirus-Dark" ]; # tray, Bluetooth, app icons
    };

    # ~/.config/caelestia/shell.json
    settings = {
      general = {
        apps = {
          terminal = [ "ghostty" ];
          audio = [ "pavucontrol" ];
          playback = [ "mpv" ];
          explorer = [
            "ghostty"
            "-e"
            "yazi"
          ];
        };
        # hypridle + hyprlock keep handling idle, lock and sleep
        idle = {
          lockBeforeSleep = false;
          timeouts = [ ];
        };
      };
      # awww keeps drawing the wallpaper (rofi-wallpaper); Caelestia's own
      # wallpaper layer would cover it until a wallpaper is picked there
      background.wallpaperEnabled = false;

      # Match Hyprland (hyprland/lua/30-look.lua): 10px corners, slim frame,
      # translucent panels like Dunst's (85%) over Hyprland's blur.
      border = {
        thickness = 6;
        rounding = 10;
      };
      appearance = {
        rounding.scale = 0.7;
        transparency = {
          enabled = true;
          base = 0.85;
          layers = 0.4;
        };
        # Upstream's text font (Google Sans Flex) is not packaged in nixpkgs
        font = {
          headline.family = sans;
          title.family = sans;
          body.family = sans;
          label.family = sans;
          mono.family = "CaskaydiaCove NF";
        };
      };
      bar.clock.showDate = true;
    };
  };

  # Scheme "hyprland": the Tokyo Night accents (caelestia-accents tokyo)
  xdg.configFile."caelestia/schemes/hyprland/default/dark.txt".text = scheme;
  # The saved accent choice (caelestia-accents) is applied before it starts
  systemd.user.services.caelestia.Service.ExecStartPre =
    "-${caelestia-accents}/bin/caelestia-accents restore";
  home.packages = [ caelestia-accents ];

  # ~/.config/caelestia/config.json, read by caelestia-lib (shell and CLI);
  # the Home Manager module does not generate this file.
  xdg.configFile."caelestia/config.json".text = builtins.toJSON {
    apps = {
      terminal = [ "ghostty" ];
      browser = [ "zen-beta" ];
      editor = [
        "ghostty"
        "-e"
        "nvim"
      ];
      explorer = [
        "ghostty"
        "-e"
        "yazi"
      ];
    };
    paths = {
      wallpapersDir = "${home}/nixos/wallpapers";
      screenshotsDir = "${home}/Pictures/Screenshots";
      recordingsDir = "${home}/Videos/Recordings";
    };
    # Fixed scheme: don't switch mode or flavour from the wallpaper
    scheme.smart = {
      mode = false;
      flavour = false;
    };
    # Static colours: no target may rewrite terminal, Hyprland, GTK, Qt or
    # app colours. Re-enable targets one by one for wallpaper-based accents.
    theme.targets = lib.genAttrs [
      "terminal"
      "hypr"
      "discord"
      "spicetify"
      "pandora"
      "fuzzel"
      "btop"
      "nvtop"
      "htop"
      "gtk"
      "qt"
      "warp"
      "chromium"
      "zed"
      "cava"
    ] (_: false);
  };
}
