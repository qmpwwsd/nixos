{ ... }:

# What differs on the Mac from ../../shared.
{
  imports = [
    ./ghostty.nix
    ./mise.nix
    ./shell.nix
    ./zellij.nix
  ];

  # Config-only apps: ~/.config/<app> -> hosts/qmpwwsd/<app>/config
  # aerospace and sketchybar are kept here but not used at the moment: to use
  # them, add them to this list, install them in home.packages and switch on
  # hosts/qmpwwsd/services.
  dotfiles.host = [
    "tmux" # instead of shared/tmux
  ];
}
