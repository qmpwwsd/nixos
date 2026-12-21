{ ... }:

{
  imports = [
    ./main.nix
    ./hyprlock.nix
    ./hypridle.nix
  ];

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
