{
  lib,
  pkgs,
  config,
  ...
}:
{

  options.theme = lib.mkOption {
    type = lib.types.attrs;
    default = { };
    description = "Theme configuration options";
  };

  config.theme = {
    rounding = 17;
    gaps_in = 8;
    gaps_out = 8 * 2;
    active_opacity = 0.97;
    inactive_opacity = 0.94;
    blur = true;
    border_size = 3;
    animation_speed = "fast"; # "fast" | "medium" | "slow"
    fetch = "none"; # "nerdfetch" | "neofetch" | "pfetch" | "none"
    textColorOnWallpaper = "#3c3836"; # Gruvbox dark1

    bar = {
      # Hyprpanel
      position = "top"; # "top" | "bottom"
      transparent = true;
      transparentButtons = false;
      floating = true;
    };
  };

  # Define theme colors and utilities
  config.theme.colors =
    let
      # Convert hex color to RGB components
      hexToRgb =
        hex:
        let
          cleanHex = lib.removePrefix "#" hex;
          hexToDec =
            h:
            if h == "0" then
              0
            else if h == "1" then
              1
            else if h == "2" then
              2
            else if h == "3" then
              3
            else if h == "4" then
              4
            else if h == "5" then
              5
            else if h == "6" then
              6
            else if h == "7" then
              7
            else if h == "8" then
              8
            else if h == "9" then
              9
            else if h == "a" then
              10
            else if h == "b" then
              11
            else if h == "c" then
              12
            else if h == "d" then
              13
            else if h == "e" then
              14
            else if h == "f" then
              15
            else if h == "A" then
              10
            else if h == "B" then
              11
            else if h == "C" then
              12
            else if h == "D" then
              13
            else if h == "E" then
              14
            else if h == "F" then
              15
            else
              0;
          r = hexToDec (builtins.substring 0 1 cleanHex) * 16 + hexToDec (builtins.substring 1 1 cleanHex);
          g = hexToDec (builtins.substring 2 1 cleanHex) * 16 + hexToDec (builtins.substring 3 1 cleanHex);
          b = hexToDec (builtins.substring 4 1 cleanHex) * 16 + hexToDec (builtins.substring 5 1 cleanHex);
        in
        "${toString r},${toString g},${toString b}";

      # Convert hex color to RGB format for Hyprland
      hexToRgbFormat = hex: "rgb(${hexToRgb hex})";

      # Generate kitty color configuration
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
    in
    {
      # Gruvbox palette
      gruvbox = {
        # Dark colors
        dark0_hard = "#1d2021";
        dark0 = "#282828";
        dark0_soft = "#32302f";
        dark1 = "#3c3836";
        dark2 = "#504945";
        dark3 = "#665c54";
        dark4 = "#7c6f64";

        # Light colors
        light0_hard = "#f9f5d7";
        light0 = "#fbf1c7";
        light0_soft = "#f2e5bc";
        light1 = "#ebdbb2";
        light2 = "#d5c4a1";
        light3 = "#bdae93";
        light4 = "#a89984";

        # Bright colors
        bright_red = "#fb4934";
        bright_green = "#b8bb26";
        bright_yellow = "#fabd2f";
        bright_blue = "#83a598";
        bright_purple = "#d3869b";
        bright_aqua = "#8ec07c";
        bright_orange = "#fe8019";

        # Normal colors
        neutral_red = "#cc241d";
        neutral_green = "#98971a";
        neutral_yellow = "#d79921";
        neutral_blue = "#458588";
        neutral_purple = "#b16286";
        neutral_aqua = "#689d6a";
        neutral_orange = "#d65d0e";

        # Faded colors
        faded_red = "#9d0006";
        faded_green = "#79740e";
        faded_yellow = "#b57614";
        faded_blue = "#076678";
        faded_purple = "#8f3f71";
        faded_aqua = "#427b58";
        faded_orange = "#af3a03";
      };

      # Semantic color mappings - direct references to avoid circular dependencies
      semantic = {
        background = "#282828";
        foreground = "#ebdbb2";
        cursor = "#458588";
        cursor_text = "#282828";
        selection = "#458588";
        selection_text = "#ebdbb2";
        border = "#504945";
        active_border = "#458588";
        inactive_border = "#7c6f64";
        text_primary = "#ebdbb2";
        text_secondary = "#d5c4a1";
        text_muted = "#a89984";
        error = "#cc241d";
        warning = "#d79921";
        info = "#458588";
        success = "#98971a";
      };

      # Terminal colors (16-color palette)
      terminal = {
        color0 = "#282828";
        color1 = "#cc241d";
        color2 = "#98971a";
        color3 = "#d79921";
        color4 = "#458588";
        color5 = "#b16286";
        color6 = "#689d6a";
        color7 = "#a89984";
        color8 = "#665c54";
        color9 = "#fb4934";
        color10 = "#b8bb26";
        color11 = "#fabd2f";
        color12 = "#83a598";
        color13 = "#d3869b";
        color14 = "#8ec07c";
        color15 = "#ebdbb2";
      };

      # Utility functions
      inherit
        hexToRgb
        hexToRgbFormat
        kittyColors
        fuzzelColors
        ;
    };
}
