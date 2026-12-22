{ pkgs, ... }:

let
  # focus-or-launch <class-regex> <command...>: focus the app's window if it is
  # open (switching to its workspace), otherwise start it. Used by the app
  # shortcuts in lua/50-binds.lua; the regex is matched case-insensitively.
  focus-or-launch = pkgs.writeShellApplication {
    name = "focus-or-launch";
    runtimeInputs = [ pkgs.jq ];
    text = ''
      class="''${1:?usage: focus-or-launch <class-regex> <command...>}"
      shift
      addr=$(hyprctl clients -j |
        jq -r --arg re "$class" 'first(.[] | select(.class | test($re; "i")) | .address) // empty')
      if [ -n "$addr" ]; then
        exec hyprctl dispatch "hl.dsp.focus({ window = \"address:$addr\" })"
      fi
      exec "$@"
    '';
  };
in
{
  imports = [
    ./main.nix
    ./hyprlock.nix
    ./hypridle.nix
  ];

  home.packages = [ focus-or-launch ];

  # Electron apps (1Password, Discord, Obsidian, ...) on native Wayland, also
  # when a launcher starts them through systemd: lua/20-env.lua only reaches
  # apps Hyprland starts itself. Under XWayland they are blurry on scaled
  # monitors.
  systemd.user.sessionVariables.NIXOS_OZONE_WL = "1";

  # Session services, started with hyprland-session.target
  # (replaces the old exec-once lines).
  programs.waybar.systemd.enable = true;
  services = {
    awww.enable = true;
    cliphist.enable = true;
    hyprpolkitagent.enable = true;
    # Wi-Fi lives in the bar + rofi-wifi; nm-applet only duplicated it in the tray
    blueman-applet.enable = true; # pairing agent (PIN prompts); needs services.blueman on NixOS
  };
}
