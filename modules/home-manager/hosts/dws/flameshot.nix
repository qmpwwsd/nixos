{ config, ... }:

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
      # Tokyo Night
      uiColor = "#7aa2f7";
      contrastUiColor = "#1a1b26";
      drawColor = "#f7768e";
      drawThickness = 3;
    };
  };
}
