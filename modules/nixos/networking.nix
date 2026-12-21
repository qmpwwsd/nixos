{ hostname, ... }:

{
  networking = {
    hostName = hostname;
    networkmanager.enable = true; # nm-applet, nmcli and rofi-wifi use it
    firewall.enable = true;
  };

  # Resolve .local hosts and discover network printers/scanners.
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
