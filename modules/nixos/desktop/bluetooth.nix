{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    # Experimental: report headset battery levels to upower/waybar.
    settings.General.Experimental = true;
  };
  services.blueman.enable = true; # blueman-manager + the applet's D-Bus service
}
