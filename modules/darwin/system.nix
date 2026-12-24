{
  pkgs,
  config,
  ...
}:

{
  system = {
    stateVersion = 5;

    defaults = {
      NSGlobalDomain = {
        AppleInterfaceStyle = "Dark";
        AppleWindowTabbingMode = "fullscreen";
        NSWindowShouldDragOnGesture = true;
      };
      dock = {
        autohide = true;
        tilesize = 54;
        magnification = true;
        largesize = 75;
        mru-spaces = false;
        show-process-indicators = true;
        enable-spring-load-actions-on-all-items = true;
        mouse-over-hilite-stack = true;
        persistent-apps = [
          "/Applications/Ghostty.app"
          "/Applications/Zen.app"
          "/Applications/Google Chrome.app"
          "/Applications/Notion.app"
          "/Applications/Obsidian.app"
          "/Applications/Telegram.app"
          "/System/Applications/Mail.app"
        ];
      };
      WindowManager = {
        # GloballyEnabled = true;
        # AutoHide = true;
        EnableStandardClickToShowDesktop = false;
        StandardHideDesktopIcons = true;
        StandardHideWidgets = true;
        # StageManagerHideWidgets = true;
      };
      finder = {
        AppleShowAllExtensions = true;
        FXPreferredViewStyle = "clmv";
        _FXSortFoldersFirst = true;
        ShowPathbar = true;
      };
      # magicmouse = {
      #   MouseButtonMode = "OneButton";
      # };
      # trackpad = {
      #   TrackpadThreeFingerDrag = true;
      # };
      # menuExtraClock = {
      #   Show24Hour = true;
      # };
      # screencapture = {
      #   location = "~/Pictures/screenshots";
      # };
    };
  };

  # system.activationScripts = {
  #   applications.text = let
  #     env = pkgs.buildEnv {
  #       name = "system-applications";
  #       paths = config.environment.systemPackages;
  #       pathsToLink = "/Applications";
  #     };
  #   in
  #     pkgs.lib.mkForce ''
  #       # Set up applications.
  #       echo "setting up /Applications..." >&2
  #       rm -rf /Applications/Nix\ Apps
  #       mkdir -p /Applications/Nix\ Apps
  #       find ${env}/Applications -maxdepth 1 -type l -exec readlink '{}' + |
  #       while read src; do
  #         app_name=$(basename "$src")
  #         echo "copying $src" >&2
  #         ${pkgs.mkalias}/bin/mkalias "$src" "/Applications/Nix Apps/$app_name"
  #       done
  #     '';
  # };
}
