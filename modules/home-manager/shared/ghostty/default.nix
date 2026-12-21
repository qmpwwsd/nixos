# Default terminal. Mirrors the kitty setup (shared/kitty stays available).
{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;
    # nixpkgs builds ghostty from source on Linux only; macOS uses the release app.
    package = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.ghostty-bin else pkgs.ghostty;
    enableZshIntegration = true;
    settings = {
      theme = "TokyoNight Night";
      font-family = "Fira Code";
      font-size = 14;
      font-feature = [
        "-calt"
        "-liga"
      ]; # kitty: disable_ligatures always

      background-opacity = 0.85;
      background-blur = 10;
      window-padding-x = 10;
      window-padding-y = 10;
      window-decoration = false;
      confirm-close-surface = false;

      cursor-color = "#00ff00";
      cursor-style-blink = false;
      shell-integration-features = "no-cursor"; # keep the cursor style above

      # Splits, as in kitty
      keybind = [
        "ctrl+enter=new_split:down"
        "shift+ctrl+enter=new_split:right"
        "shift+ctrl+h=goto_split:left"
        "shift+ctrl+j=goto_split:down"
        "shift+ctrl+k=goto_split:up"
        "shift+ctrl+l=goto_split:right"
      ];
    };
  };

  home.sessionVariables.TERMINAL = "ghostty";
}
