{
  system,
  config,
  ...
}:

let
  home = config.home.homeDirectory;
  # On the Mac, the personal GitHub key uses a host alias (work account is default there).
  githubHost = if system == "aarch64-darwin" then "github.com-personal" else "github.com";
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

      ${githubHost} = {
        HostName = "github.com";
        User = "art1es23";
        IdentityFile = "${home}/.ssh/github_personal";
      };

      "bitbucket.org" = {
        HostName = "bitbucket.org";
        User = "qmpwwsd";
        IdentityFile = "${home}/.ssh/bitbucket_work";
      };
    };
  };
}
