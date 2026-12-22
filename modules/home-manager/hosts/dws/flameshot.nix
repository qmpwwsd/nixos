{ config, ... }:

let
  p = import ./theme/tokyo-night.nix;
in

# Flameshot is the default screenshot tool (Print). On Hyprland it captures
# through grim (the nixpkgs build ships the grim adapter).
{
  services.flameshot = {
    enable = true;
    settings.General = {
      savePath = "${config.home.homeDirectory}/Pictures/Screenshots";
      savePathFixed = true;
      filenamePattern = "%F_%H-%M-%S";
      saveAsFileExtension = ".png";
      disabledTrayIcon = true;
      showStartupLaunchMessage = false;
      showHelp = false;
      showDesktopNotification = true;
      copyOnDoubleClick = true;
      copyPathAfterSave = false;
      # Desktop palette (theme/tokyo-night.nix)
      uiColor = p.blue;
      contrastUiColor = p.base;
      drawColor = p.red;
      drawThickness = 3;
    };
  };
}
