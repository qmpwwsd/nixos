{
  services = {
    printing.enable = true;
    udisks2.enable = true; # mount USB drives without root (yazi, file pickers)
    gvfs.enable = true; # trash, MTP phones and network shares in GTK apps
    upower.enable = true; # battery info for waybar and rofi-battery
    power-profiles-daemon.enable = true;
    fwupd.enable = true; # firmware updates: fwupdmgr update
    fstrim.enable = true; # weekly SSD TRIM
    gnome.gnome-keyring.enable = true; # secrets for browsers, VS Code, nm-applet
  };

  security.pam.services.sddm.enableGnomeKeyring = true;

  zramSwap.enable = true; # compressed RAM swap
}
