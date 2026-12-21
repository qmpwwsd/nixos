{
  hostname,
  username,
  pkgs,
  ...
}:

{
  imports = [
    (./. + "/hosts/${hostname}")
    (./. + "/users/${username}.nix")
    ./dotfiles.nix
    ./shared
  ];

  home = {
    inherit username;
    stateVersion = "24.05";
    sessionVariables = {
      EDITOR = "nvim";
    };
    packages = with pkgs; [
      dejavu_fonts
      jetbrains-mono
      noto-fonts
      noto-fonts-color-emoji
      font-awesome
      fira-code
      powerline-fonts
      powerline-symbols
      nerd-fonts.symbols-only
    ];
  };

  fonts.fontconfig.enable = true;

  systemd.user.startServices = "sd-switch";

  programs.home-manager.enable = true;
}
