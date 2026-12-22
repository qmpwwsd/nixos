{ ... }:

# mise: per-project language versions (replaces asdf). Activated in fish and
# zsh (no shims): entering a project with mise.toml or .tool-versions switches
# versions. Also reads .nvmrc, .node-version, .python-version and
# .ruby-version. Global defaults below; Nix's nodejs (packages/dev.nix) is the
# fallback outside mise.
{
  programs.mise = {
    enable = true;
    enableFishIntegration = true;
    enableZshIntegration = true;

    # ~/.config/mise/config.toml: [tools] and [settings]
    globalConfig.tools = {
      node = "24.1.0";
    };
    globalConfig.settings = {
      idiomatic_version_file_enable_tools = [
        "node"
        "python"
        "ruby"
      ];
      experimental = false;
    };
  };
}
