{ pkgs, ... }:

# The ollama server runs as a NixOS service (services.ollama in hosts/dws).
{
  home.packages = with pkgs; [
    aichat
    claude-code
    oterm # TUI for ollama
  ];
}
