# Cross-platform user config (NixOS and macOS).
{
  imports = [
    ./ghostty
    ./git
    ./nvim
    ./ssh
    ./yazi
    ./shell # fish (default) + zsh
  ];

  # Config-only apps: ~/.config/<app> -> shared/<app>/config
  dotfiles.shared = [
    "bat"
    "gomi"
    "kitty"
    "tmux"
  ];
}
