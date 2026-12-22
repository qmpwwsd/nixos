#!/usr/bin/env bash
# Shared helpers for the rofi menus. Source it: . "$(dirname "$0")/lib.sh"

ROFI_THEMES="$HOME/.config/rofi/themes"

# Desktop palette as $palette_<name> (theme/tokyo-night.nix via theme/default.nix)
# shellcheck source=/dev/null
. "$HOME/.config/theme/palette.sh" 2>/dev/null || true
: "${palette_accent:=#33ccff}" "${palette_base:=#1a1b26}" "${palette_blue:=#7aa2f7}"

# menu THEME PROMPT MESSAGE [rofi args...]
# Reads one entry per line on stdin and prints the chosen row's index
# (empty on cancel). Entries may use Pango markup.
menu() {
  local theme=$1 prompt=$2 mesg=$3
  shift 3
  local args=(-dmenu -i -markup-rows -format i -no-custom -theme "$ROFI_THEMES/$theme.rasi" -p "$prompt")
  [[ -n $mesg ]] && args+=(-mesg "$mesg")
  rofi "${args[@]}" "$@"
}

# ask PROMPT [MESSAGE] [--password] -> prints what was typed
ask() {
  local prompt=$1 mesg=${2:-} args=()
  [[ ${3:-} == --password ]] && args+=(-password)
  [[ -n $mesg ]] && args+=(-mesg "$mesg")
  rofi -dmenu -theme "$ROFI_THEMES/prompt.rasi" -p "$prompt" -l 0 "${args[@]}" </dev/null
}

# confirm QUESTION -> succeeds if the user picked Yes
confirm() {
  local choice
  choice=$(printf '󰗡  Yes\n󰅚  Cancel\n' |
    rofi -dmenu -format i -no-custom -markup-rows -u 0 \
      -theme "$ROFI_THEMES/confirm.rasi" -p "" -mesg "$1")
  [[ $choice == 0 ]]
}

# notify APP TITLE [BODY] [ICON] — replaces the previous notification of the same menu
notify() {
  notify-send -a "$1" -h "string:x-dunst-stack-tag:rofi-$1" -i "${4:-}" "$2" "${3:-}"
}

# Escape text for Pango markup (SSIDs, device names, clipboard text)
esc() {
  local s=${1//&/&amp;}
  s=${s//</&lt;}
  printf '%s' "${s//>/&gt;}"
}

# Dim secondary text inside an entry
dim() { printf "<span alpha='55%%'>%s</span>" "$1"; }
