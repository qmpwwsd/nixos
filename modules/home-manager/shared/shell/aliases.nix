{
  config,
  lib,
  pkgs,
  ...
}:

# Shell aliases for fish and zsh (git shortcuts are in ./git-shortcuts.nix,
# eza's ls/ll/la/lt come from programs.eza). Interactive only; scripts still
# see the real commands. Linux-only groups are skipped on macOS.
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
  nixos = "${config.home.homeDirectory}/nixos";
in
{
  home.shellAliases = lib.mkMerge [
    {
      # Tools
      v = "nvim";
      y = "yazi";
      gst = "lazygit";
      lzd = "lazydocker";
      p = "posting";
      pf = "puffin";
      d = "ddgr";
      jl = "jless";
      tl = "tldr";
      top = "btop";
      ff = "fastfetch";

      # Safer defaults
      rm = "gomi"; # trash instead of delete
      cp = "cp -iv";
      mv = "mv -iv";
      mkdir = "mkdir -pv";
      cat = "bat -pp"; # highlighted, no pager
      visudo = "sudo -E visudo";

      # Navigation and shell
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      c = "clear";
      q = "exit";
      reload = "exec $SHELL"; # restart the login shell (picks up new config)
      paths = "printenv PATH | tr ':' '\\n'";
      to-fish = "exec fish"; # switch this terminal; the login shell is in users.nix
      to-zsh = "exec zsh";

      # Archives (ouch: any format)
      x = "ouch decompress";
      pack = "ouch compress";

      # Network
      ports = if isDarwin then "lsof -iTCP -sTCP:LISTEN -n -P" else "ss -tulpn";
      myip = "xh -b ifconfig.me";
      speed = "speedtest-cli --simple";

      # This repo
      cdnix = "cd ${nixos}";
      cnix = "nvim ${nixos}";
      cn = "nvim ~/.config/nvim";
      cz = "nvim ${nixos}/modules/home-manager/shared/shell"; # shell config
      rnix = if isDarwin then "sudo darwin-rebuild switch --flake ${nixos}" else "nh os switch ${nixos}";
      nfu = "nix flake update --flake ${nixos}"; # update all inputs (then rnix)
      nsearch = "nh search";
    }

    (lib.mkIf (!isDarwin) {
      # NixOS rebuilds
      ntest = "nh os test ${nixos}"; # apply until reboot, no boot entry
      nboot = "nh os boot ${nixos}"; # apply at next boot
      nclean = "nh clean all --keep 3";

      # systemd
      sc = "systemctl";
      scu = "systemctl --user";
      jf = "journalctl -f";
      jfu = "journalctl --user -f";
      failed = "systemctl --failed; systemctl --user --failed";

      # Desktop
      hc = "hyprctl";
      ds = "desktop-shell"; # status / toggle / waybar / caelestia
    })
  ];
}
