{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "qmpwwsd";
        email = "dreamwinamounts.dev@gmail.com";
      };
      init.defaultBranch = "master";
      core.editor = "nvim";
      # commit.gpgsign = true;
      # pull.rebase = true;
      # rebase.autoStash = true;
    };
  };
}
