# The palette (tokyo-night.nix) rendered for each config language. Plain
# function, not a module, so modules can use it without depending on each
# other's options: theme/default.nix writes the files, waybar inlines css.
{ lib }:

let
  palette = import ./tokyo-night.nix;
  names = lib.attrNames palette;
  lines = fmt: lib.concatMapStrings (name: fmt name palette.${name} + "\n") names;
  header =
    open: close: "${open} Generated from theme/tokyo-night.nix; edit that file instead.${close}\n";
in
{
  # rofi cannot use variables inside linear-gradient() or highlight, so those
  # get whole-value variables of their own.
  rasi =
    header "//" ""
    + "* {\n"
    + lines (n: v: "    ${n}: ${v};")
    + "    accent-gradient: linear-gradient(135deg, ${palette.accent}, ${palette.accent2});\n"
    + "    accent-highlight: bold ${palette.accent};\n"
    + "}\n";

  # GTK CSS (waybar)
  css = header "/*" " */" + lines (n: v: "@define-color ${n} ${v};");

  # Shell: $palette_<name>
  sh = header "#" "" + lines (n: v: "palette_${n}='${v}'");

  # Lua (Hyprland): hex without "#", e.g. "rgba(" .. p.accent .. "ee)"
  lua =
    header "--" "" + "return {\n" + lines (n: v: "  ${n} = \"${lib.removePrefix "#" v}\",") + "}\n";
}
