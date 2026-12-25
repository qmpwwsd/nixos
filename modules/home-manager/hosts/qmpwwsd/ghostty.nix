{ lib, ... }:

# Ghostty on the Mac: its own full settings instead of shared/ghostty (tabs in
# the title bar, clipboard, quick terminal). The app comes from Homebrew.
{
  programs.ghostty = {
    package = lib.mkForce null;
    settings = lib.mkForce {
      auto-update-channel = "stable";
      language = "en";
      theme = "TokyoNight Night";
      font-family = "Fira Code";
      font-feature = [
        "-calt"
        "-liga"
      ];
      font-size = 14;
      # Fira Code draws these arrows wider than one cell
      font-codepoint-map = "U+2191,U+2193,U+2195=Menlo";
      macos-titlebar-style = "tabs";
      macos-titlebar-proxy-icon = "hidden";
      macos-option-as-alt = true;
      confirm-close-surface = false;
      window-theme = "auto";
      # Fill the window: no edge above or below, colors run to the border.
      # 2 pixels taller rows: 49 of them fill a maximized window on this screen.
      window-padding-x = 4;
      window-padding-y = 0;
      window-padding-color = "extend";
      adjust-cell-height = 2;
      window-inherit-working-directory = true;
      window-inherit-font-size = true;
      window-decoration = true;
      window-padding-balance = "equal";
      window-save-state = "always";
      window-vsync = true;
      maximize = true;
      background-opacity = 0.85;
      background-blur = 10;
      link-url = true;
      link-previews = true;
      shell-integration = "detect";
      cursor-color = "#00ff00";
      cursor-style = "block";
      cursor-style-blink = false;
      mouse-hide-while-typing = true;
      focus-follows-mouse = true;
      clipboard-read = "ask"; # a program must ask before reading the clipboard
      clipboard-write = "allow";
      copy-on-select = true;
      desktop-notifications = true;
      scrollback-limit = 100000;
      quick-terminal-position = "top";
      quick-terminal-animation-duration = 0.15;
      shell-integration-features = "no-cursor,sudo,title";
      keybind = [
        "ctrl+shift+up=jump_to_prompt:-1"
        "ctrl+shift+down=jump_to_prompt:1"
        "cmd+r=reload_config"
        "shift+ctrl+r=reload_config"
        "ctrl+shift+c=copy_to_clipboard"
        "ctrl+shift+v=paste_from_clipboard"
        "ctrl+shift+enter=new_split:right"
        "ctrl+shift+minus=new_split:down"
        "ctrl+enter=new_split:down"
        "ctrl+shift+h=goto_split:left"
        "ctrl+shift+l=goto_split:right"
        "ctrl+shift+k=goto_split:up"
        "ctrl+shift+j=goto_split:down"
        "ctrl+shift+alt+h=resize_split:left,20"
        "ctrl+shift+alt+l=resize_split:right,20"
        "ctrl+shift+alt+k=resize_split:up,20"
        "ctrl+shift+alt+j=resize_split:down,20"
        "ctrl+shift+e=equalize_splits"
        "ctrl+shift+t=new_tab"
        "ctrl+shift+w=close_surface"
        "ctrl+tab=next_tab"
        "ctrl+shift+tab=previous_tab"
        "ctrl+equal=increase_font_size:1"
        "ctrl+minus=decrease_font_size:1"
        "ctrl+0=reset_font_size"
        "global:ctrl+grave_accent=toggle_quick_terminal"
      ];
    };
  };
}
