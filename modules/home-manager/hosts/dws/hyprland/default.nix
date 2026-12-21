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
    network-manager-applet.enable = true;
    blueman-applet.enable = true; # needs services.blueman on NixOS
  };
}
