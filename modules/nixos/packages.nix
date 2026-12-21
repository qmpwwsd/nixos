{ pkgs, ... }:

# System-wide essentials only. User apps and dev tools are home-manager
# modules under modules/home-manager/hosts/dws/packages.
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    git
    curl
    wget

    # Hardware and power
    pciutils
    lm_sensors
    ethtool
    iw
    upower
    acpi
    mesa-demos

    # Networking
    wireguard-tools

    # Spell checking (system-wide dictionaries)
    hunspell
    hunspellDicts.en_US
    hunspellDicts.uk_UA
  ];
}
