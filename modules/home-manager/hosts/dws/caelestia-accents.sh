# caelestia-accents [wallpaper|tokyo|toggle|status|restore]
# Packaged by caelestia.nix (writeShellApplication adds the shebang and
# `set -euo pipefail`). Switches Caelestia between colours generated from the
# current wallpaper and the Tokyo Night scheme "hyprland".

state="${XDG_STATE_HOME:-$HOME/.local/state}/caelestia-accents"
current=$(cat "$state" 2>/dev/null || echo tokyo)

# The wallpaper on screen: the rofi menu's last pick, else what awww shows
wallpaper() {
  local link="$HOME/.cache/wallpaper/current"
  if [[ -e $link ]]; then
    readlink -f "$link"
  elif command -v awww >/dev/null; then
    awww query 2>/dev/null | sed -n 's/.*currently displaying: image: //p' | head -1
  fi
}

apply() {
  case $1 in
    wallpaper)
      local wall
      wall=$(wallpaper)
      # Record it first: the dynamic scheme is generated from Caelestia's
      # wallpaper state (falls back to its default wallpaper)
      [[ -n $wall ]] && caelestia wallpaper set --no-smart "$wall" >/dev/null 2>&1 || true
      caelestia scheme set -n dynamic
      ;;
    tokyo) caelestia scheme set -n hyprland ;;
  esac
}

set_mode() {
  mkdir -p "$(dirname "$state")"
  echo "$1" >"$state"
  apply "$1"
  local label="Tokyo Night"
  [[ $1 == wallpaper ]] && label="from the wallpaper"
  notify-send -a Caelestia -i preferences-desktop-theme "Accents" "Colours: $label" || true
}

case ${1:-status} in
  status) echo "$current" ;;
  wallpaper | tokyo) set_mode "$1" ;;
  toggle) if [[ $current == wallpaper ]]; then set_mode tokyo; else set_mode wallpaper; fi ;;
  restore) apply "$current" ;;
  *)
    echo "usage: caelestia-accents [wallpaper|tokyo|toggle|status|restore]" >&2
    exit 2
    ;;
esac
