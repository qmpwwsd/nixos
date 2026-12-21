{
  system,
  config,
  ...
}:

let
  rebuildCmd =
    if (system == "aarch64-darwin") then
      "sudo darwin-rebuild switch --flake ~/nixos"
    else
      "nh os switch ~/nixos";
in
{
  # Home Manager owns ~/.zshrc (so module integrations like yazi's `yy`
  # wrapper are loaded) and sources the hand-written config from the repo.
  programs.zsh = {
    enable = true;
    shellAliases.rnix = rebuildCmd;
    initContent = ''
      source "${config.home.homeDirectory}/.config/zsh/.zshrc"
    '';
  };

  dotfiles.shared = [ "zsh" ];
}
