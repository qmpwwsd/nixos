{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.displayManager = {
    defaultSession = "hyprland";
    sddm = {
      enable = true;
      wayland.enable = true;
      theme = "sddm-astronaut-theme"; # sugar-dark needed Qt5, which nixpkgs dropped
      extraPackages = [ pkgs.sddm-astronaut ];
    };
  };
  environment.systemPackages = [ pkgs.sddm-astronaut ];

  programs = {
    zsh.enable = true;
    hyprland = {
      enable = true;
      xwayland.enable = true;
      systemd.setPath.enable = true;
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  security.pam.services.hyprlock = { };
}
