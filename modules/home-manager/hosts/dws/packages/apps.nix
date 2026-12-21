{ pkgs, ... }:

# GUI apps. 1Password is a NixOS module (programs._1password-gui in hosts/dws).
{
  home.packages = with pkgs; [
    # Browsers
    firefox
    google-chrome

    # Productivity
    file-roller
    kdePackages.okular
    libreoffice-qt
    logseq
    obsidian
    postman

    # Communication
    discord
    fractal # Matrix (GNOME)
    iamb # Matrix (TUI)
    telegram-desktop

    # Media and design
    figma-linux
    spotify
  ];
}
