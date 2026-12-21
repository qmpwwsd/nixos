{ ... }:

{
  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "qmpwwsd";
          email = "dreamwinamounts.dev@gmail.com";
        };
        init.defaultBranch = "master";
        core.editor = "nvim";
        merge.conflictStyle = "zdiff3"; # shows the original in conflicts (delta renders it)
        diff.colorMoved = "default";
        # commit.gpgsign = true;
        # pull.rebase = true;
        # rebase.autoStash = true;
      };
    };

    # Diffs: delta for git (diff, log -p, show, blame) with the bat Tokyo Night
    # theme (shared/bat); `n`/`N` jump between files in the pager.
    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        line-numbers = true;
        hyperlinks = true;
        syntax-theme = "tokyonight_night";
        file-style = "bold #7dcfff";
        hunk-header-style = "file line-number syntax";
      };
    };

    # lazygit renders diffs with delta; `|` cycles to difftastic (structural)
    # and back to plain git.
    lazygit = {
      enable = true;
      settings.git.diffRenderers = [
        { command = "delta --{{colorScheme}} --paging=never"; }
        {
          type = "extDiff";
          command = "difft --color=always --background={{colorScheme}} --context={{diffContext}}";
          name = "difftastic";
        }
        {
          type = "rawGit";
          name = "git";
        }
      ];
    };
  };
}
