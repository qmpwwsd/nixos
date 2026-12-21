{ pkgs, ... }:

# fish: the default login shell (modules/nixos/users.nix); `to-zsh` switches.
# Shared tools, aliases and environment come from ./default.nix and ./tools.nix.
let
  plugins = with pkgs.fishPlugins; [
    fzf-fish # Ctrl+Alt+F files, Ctrl+Alt+L git log, Ctrl+Alt+S git status, Ctrl+Alt+P processes
    forgit # interactive git with fzf: ga, gd, glo, gco, ...
    done # desktop notification when a long command finishes in another window
    autopair # auto-close brackets and quotes
    puffer # !! / !$ expansion, ... -> ../..
    colored-man-pages
  ];
in
{
  programs.fish = {
    enable = true;
    plugins = map (p: {
      name = p.pname;
      inherit (p) src;
    }) plugins;

    shellAbbrs = import ./git-shortcuts.nix;

    interactiveShellInit = ''
      set -g fish_greeting # no banner

      # Vi mode cursor shapes
      set -g fish_cursor_default block
      set -g fish_cursor_insert line
      set -g fish_cursor_replace_one underscore
      set -g fish_cursor_visual block

      # fzf.fish: atuin owns Ctrl+R; Ctrl+V stays paste (variables on Ctrl+Alt+V)
      fzf_configure_bindings --history= --variables=\e\cv
      set -g fzf_fd_opts --hidden --exclude .git
      set -g fzf_preview_dir_cmd eza --tree --color=always
      set -g fzf_preview_file_cmd bat -n --color=always --line-range :500

      # done: only for commands longer than 10 s
      set -g __done_min_cmd_duration 10000
    '';
  };

  # Vi key bindings must be chosen before the plugins (conf.d) bind their keys,
  # otherwise switching modes would wipe them; conf.d runs in name order.
  xdg.configFile."fish/conf.d/00-vi-mode.fish".text = ''
    set -g fish_key_bindings fish_vi_key_bindings
  '';
}
