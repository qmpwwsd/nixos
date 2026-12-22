# dws: AMD laptop (eDP-1) with an external 1440p monitor (HDMI-A-1).
{ lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./laptop.nix
    ../../modules/nixos/desktop
  ];

  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 3; # boot menu matches the nh clean retention
    };
    efi.canTouchEfiVariables = true;
  };

  # GUI password prompts for ssh/sudo -A (script linked from hosts/dws/rofi).
  environment.variables = {
    SSH_ASKPASS = lib.mkForce "$HOME/.config/rofi/scripts/rofi-askpass";
    SUDO_ASKPASS = lib.mkForce "$HOME/.config/rofi/scripts/rofi-askpass";
  };

  system.stateVersion = "24.05";
}
