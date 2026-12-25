{ ... }:

# Desktop apps, plus the tools nixpkgs doesn't have. The same list as
# packages/Brewfile.desktop in github.com/qmpwwsd/dotfiles (Macs without Nix).
{
  homebrew = {
    enable = true;
    onActivation = {
      cleanup = "none"; # never remove an app that isn't listed here
      upgrade = false; # applying a setting doesn't also upgrade apps
      autoUpdate = false;
    };

    brews = [
      "schemathesis"
      {
        name = "qmpwwsd/tap/nika";
        trusted = true;
      }
      {
        name = "kackerx/tap/sqlmux";
        trusted = true;
      }
    ];

    casks = [
      "1password"
      "aldente"
      "binance"
      "claude"
      "dbeaver-community"
      "deepl"
      "discord"
      "docker-desktop"
      "eul"
      "figma"
      "font-fira-code"
      "font-symbols-only-nerd-font"
      "ghostty"
      "google-chrome"
      "insomnia"
      "keka"
      "keycastr"
      "miro"
      "mongodb-compass"
      "ngrok"
      "notion"
      "obsidian"
      "raycast"
      "redis-insight"
      "shottr"
      "spotify"
      "telegram"
      "wireshark-app"
      "zed"
      "zen"
    ];
  };
}
