{
  config,
  lib,
  pkgs,
  ...
}:

# Desktop shell for the Hyprland session: Waybar (+ Dunst, rofi menus) or
# Caelestia. Both are installed; exactly one runs. Switch live, no rebuild:
#   desktop-shell toggle | waybar | caelestia | status    (Super+Shift+D)
# The choice is remembered in ~/.local/state/desktop-shell and used at the next
# login; qmpwwsd.desktop.shell is only the default until a choice is made.
#
# Keybindings call `shell-menu <name>`, which opens the running shell's own
# panel: Caelestia's drawers in Caelestia, the rofi menus in Waybar. Menus
# Caelestia has no equivalent for (help, clipboard, recording, wallpaper) stay
# rofi, which shares the palette (rofi/config/themes/palette.rasi).
let
  cfg = config.qmpwwsd.desktop.shell;
  target = config.wayland.systemd.target;

  desktop-shell = pkgs.writeShellApplication {
    name = "desktop-shell";
    runtimeInputs = with pkgs; [
      coreutils
      systemd
      libnotify
    ];
    text = ''
      state="''${XDG_STATE_HOME:-$HOME/.local/state}/desktop-shell"
      current() { cat "$state" 2>/dev/null || echo ${cfg}; }

      start() {
        case "$1" in
          waybar)
            systemctl --user unmask --runtime dunst.service >/dev/null 2>&1 || true
            systemctl --user stop caelestia.service || true
            systemctl --user start waybar.service
            ;; # dunst comes back by D-Bus activation on the next notification
          caelestia)
            # Masked for this boot so D-Bus can't start Dunst and take the
            # notification name before Caelestia does
            systemctl --user mask --runtime dunst.service >/dev/null 2>&1 || true
            systemctl --user stop waybar.service dunst.service || true
            # restart: claims the notification name even if already running
            systemctl --user restart caelestia.service
            ;;
          *) echo "unknown shell: $1" >&2; exit 2 ;;
        esac
      }

      case "''${1:-status}" in
        status) current ;;
        login) start "$(current)" ;;
        toggle | waybar | caelestia)
          next="$1"
          if [ "$next" = toggle ]; then
            if [ "$(current)" = waybar ]; then next=caelestia; else next=waybar; fi
          fi
          mkdir -p "$(dirname "$state")"
          echo "$next" >"$state"
          start "$next"
          notify-send -a desktop-shell "Desktop shell" "Switched to $next" || true
          ;;
        *) echo "usage: desktop-shell [status|toggle|waybar|caelestia]" >&2; exit 2 ;;
      esac
    '';
  };

  # shell-menu <name>: the running shell's panel for <name>
  shell-menu = pkgs.writeShellApplication {
    name = "shell-menu";
    runtimeInputs = with pkgs; [
      systemd
      dunst
      procps
    ];
    text = ''
      name="''${1:?usage: shell-menu <launcher|power|wifi|bluetooth|dashboard|notifications|...>}"

      if systemctl --user is-active --quiet caelestia.service; then
        drawer=""
        case "$name" in
          launcher) drawer=launcher ;;
          power) drawer=session ;;
          wifi | bluetooth) drawer=utilities ;; # quick toggles; pickers in the bar
          dashboard) drawer=dashboard ;;
          notifications) drawer=sidebar ;;
          bar) drawer=bar ;;
          notifications-clear) exec caelestia shell ipc notifs clear ;;
          dnd) exec caelestia shell ipc notifs toggleDnd ;;
        esac
        if [ -n "$drawer" ]; then
          exec caelestia shell ipc drawers toggle "$drawer"
        fi
      fi

      case "$name" in
        dashboard) exit 0 ;; # Caelestia only
        notifications) exec dunstctl history-pop ;;
        notifications-clear) exec dunstctl close-all ;;
        dnd) exec dunstctl set-paused toggle ;;
        bar) exec pkill -SIGUSR1 waybar ;;
        *) exec "$HOME/.config/rofi/scripts/rofi-$name" ;;
      esac
    '';
  };
in
{
  options.qmpwwsd.desktop.shell = lib.mkOption {
    type = lib.types.enum [
      "waybar"
      "caelestia"
    ];
    default = "waybar";
    description = ''
      Default desktop shell for the Hyprland session, used until one is picked
      with `desktop-shell` (which remembers the choice across logins).
    '';
  };

  config = {
    home.packages = [
      desktop-shell
      shell-menu
    ];

    # Neither shell starts on its own; the login unit starts the chosen one.
    systemd.user.services = {
      waybar.Install.WantedBy = lib.mkForce [ ];
      caelestia.Install.WantedBy = lib.mkForce [ ];

      desktop-shell = {
        Unit = {
          Description = "Start the selected desktop shell (Waybar or Caelestia)";
          After = [ target ];
          PartOf = [ target ];
        };
        Service = {
          Type = "oneshot";
          ExecStart = "${lib.getExe desktop-shell} login";
        };
        Install.WantedBy = [ target ];
      };
    };
  };
}
