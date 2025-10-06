# Dynamic theming utilities
{ lib }:
let
  # Convert hex color to RGB components
  hexToRgb =
    hex:
    let
      # Remove # if present
      cleanHex = lib.removePrefix "#" hex;
      # Convert hex to decimal
      hexToDec = h: lib.toIntBase16 h;
      r = hexToDec (builtins.substring 0 2 cleanHex);
      g = hexToDec (builtins.substring 2 2 cleanHex);
      b = hexToDec (builtins.substring 4 2 cleanHex);
    in
    "${toString r},${toString g},${toString b}";

  # Convert hex color to RGB format for Hyprland
  hexToRgbFormat = hex: "rgb(${hexToRgb hex})";
in
{
  inherit hexToRgb hexToRgbFormat;

  # Generate kitty color configuration from theme colors
  kittyColors = colors: {
    foreground = colors.semantic.foreground;
    background = colors.semantic.background;
    color0 = colors.terminal.color0;
    color1 = colors.terminal.color1;
    color2 = colors.terminal.color2;
    color3 = colors.terminal.color3;
    color4 = colors.terminal.color4;
    color5 = colors.terminal.color5;
    color6 = colors.terminal.color6;
    color7 = colors.terminal.color7;
    color8 = colors.terminal.color8;
    color9 = colors.terminal.color9;
    color10 = colors.terminal.color10;
    color11 = colors.terminal.color11;
    color12 = colors.terminal.color12;
    color13 = colors.terminal.color13;
    color14 = colors.terminal.color14;
    color15 = colors.terminal.color15;
    selection_background = colors.semantic.selection;
    selection_foreground = colors.semantic.selection_text;
    cursor = colors.semantic.cursor;
    cursor_text_color = colors.semantic.cursor_text;
  };

  # Generate fuzzel color configuration
  fuzzelColors = colors: {
    background = "${colors.semantic.background}ff";
    text = "${colors.semantic.foreground}ff";
    match = "${colors.semantic.info}ff";
    selection = "${colors.gruvbox.dark3}ff";
    selection-text = "${colors.semantic.foreground}ff";
    border = "${colors.semantic.active_border}ff";
  };

  # Generate waybar color configuration
  waybarColors = colors: {
    background = colors.semantic.background;
    foreground = colors.semantic.foreground;
    border = colors.semantic.border;
    text = colors.semantic.text_primary;
    text_secondary = colors.semantic.text_secondary;
    error = colors.semantic.error;
    warning = colors.semantic.warning;
    info = colors.semantic.info;
    success = colors.semantic.success;
  };

  # Generate hyprland border colors
  hyprlandBorders = colors: {
    active_border = colors.semantic.active_border;
    inactive_border = colors.semantic.inactive_border;
  };

  # Generate CSS variables for web-based applications
  cssVariables = colors: {
    "--bg-primary" = colors.semantic.background;
    "--bg-secondary" = colors.gruvbox.dark1;
    "--fg-primary" = colors.semantic.foreground;
    "--fg-secondary" = colors.semantic.text_secondary;
    "--fg-muted" = colors.semantic.text_muted;
    "--border-color" = colors.semantic.border;
    "--accent-color" = colors.semantic.active_border;
    "--error-color" = colors.semantic.error;
    "--warning-color" = colors.semantic.warning;
    "--info-color" = colors.semantic.info;
    "--success-color" = colors.semantic.success;
    "--selection-bg" = colors.semantic.selection;
    "--selection-fg" = colors.semantic.selection_text;
  };
}
