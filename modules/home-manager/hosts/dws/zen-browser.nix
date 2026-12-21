{ inputs, ... }:

# Zen Browser (beta channel), the default browser: command and window class
# are both "zen-beta". Firefox stays installed (packages/apps.nix) as a
# fallback. setAsDefaultBrowser adds the web types to xdg.mimeApps; the other
# default apps are in default-apps.nix.
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
  };

}
