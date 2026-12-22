# Yazi file manager, fully declarative. Plugins come from nixpkgs' yaziPlugins,
# which are pinned to versions that match the packaged yazi.
{ pkgs, lib, ... }:

let
  isLinux = pkgs.stdenv.hostPlatform.isLinux;
in
{
  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    shellWrapperName = "yy"; # `yy` opens yazi and cds to its last dir on exit

    settings = import ./settings.nix;
    keymap = import ./keymap.nix { inherit isLinux; };
    initLua = ./init.lua;

    plugins = {
      inherit (pkgs.yaziPlugins)
        bookmarks
        chmod
        compress
        diff
        full-border
        git
        glow
        jump-to-char
        lazygit
        mediainfo
        miller
        office
        ouch
        relative-motions
        smart-enter
        smart-filter
        smart-paste
        sudo
        toggle-pane
        ;
    }
    // lib.optionalAttrs isLinux {
      inherit (pkgs.yaziPlugins)
        drag
        gvfs
        recycle-bin
        wl-clipboard
        ;
    };

    flavors.tokyo-night = pkgs.fetchFromGitHub {
      owner = "BennyOe";
      repo = "tokyo-night.yazi";
      rev = "8e6296f14daff24151c736ebd0b9b6cd89b02b03";
      hash = "sha256-LArhRteD7OQRBguV1n13gb5jkl90sOxShkDzgEf3PA0=";
    };
    theme.flavor = {
      dark = "tokyo-night";
      light = "tokyo-night";
    };

    # Tools the previewers, openers and plugins call, on yazi's PATH only.
    extraPackages =
      with pkgs;
      [
        _7zz # archive previews and `compress`
        exiftool
        file # MIME detection: the open rules and previewers match on it
        fd
        ffmpeg # video thumbnails
        fzf
        glow
        imagemagick
        jq
        mediainfo
        miller
        ouch
        poppler-utils # PDF previews
        resvg # SVG previews
        ripgrep
        zoxide
      ]
      ++ lib.optionals isLinux [
        glib # `gio` for the gvfs plugin
        ripdrag # drag plugin
        trash-cli # recycle-bin plugin
        wl-clipboard
      ];
  };
}
