{
  system,
  config,
  lib,
  ...
}:

# GitHub: one host alias per account, so remotes pick the key explicitly
# (git@github-qmpwwsd:qmpwwsd/repo.git). GitHub's SSH user is always "git";
# the account is identified by the key.
let
  home = config.home.homeDirectory;
  isDarwin = system == "aarch64-darwin";

  github = key: {
    HostName = "github.com";
    User = "git";
    IdentityFile = "${home}/.ssh/${key}";
    IdentitiesOnly = "yes";
  };
in
{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        AddKeysToAgent = "yes";
        ServerAliveInterval = 60;
      };

      "github-qmpwwsd" = github "github_qmpwwsd"; # main account
      "github-art1es23" = github "github_art1es23"; # second account, push mirror
    }
    # Plain github.com uses the main account here. On the Mac the work account
    # owns github.com, and the personal key keeps its old alias.
    // lib.optionalAttrs (!isDarwin) { "github.com" = github "github_qmpwwsd"; }
    // lib.optionalAttrs isDarwin { "github.com-personal" = github "github_personal"; };
  };
}
