{ config, ... }:

{
  dotfiles.host = [ "asdf" ];
  home.file.".tool-versions".source =
    config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/asdf/.tool-versions";
}
