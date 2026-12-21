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

    # Reopen the previous windows and tabs on every start, not only after a
    # crash (Firefox and Zen default to a new start page). "default": still
    # changeable in Settings → General → Startup.
    policies.Preferences = {
      "browser.startup.page" = {
        Value = 3;
        Status = "default";
      };
      "browser.sessionstore.resume_from_crash" = {
        Value = true;
        Status = "default";
      };
    };
  };
}
