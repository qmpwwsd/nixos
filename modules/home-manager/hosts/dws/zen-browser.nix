{ inputs, ... }:

# Zen Browser (beta channel), the default browser: command and window class
# are both "zen-beta". Firefox stays installed (packages/apps.nix) as a
# fallback. setAsDefaultBrowser fills xdg.mimeApps, which now owns
# ~/.config/mimeapps.list, so other handlers that file had are kept here.
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
      "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
      "x-scheme-handler/ton" = "org.telegram.desktop.desktop";
      "x-scheme-handler/claude-cli" = "claude-code-url-handler.desktop";
    };
  };
}
