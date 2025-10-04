# Centralized color definitions for dynamic theming
{ lib, ... }: {
  config.theme.colors = {
    # Gruvbox palette
    gruvbox = {
      # Dark colors
      dark0_hard  = "#1d2021"; # #1d2021
      dark0       = "#282828"; # #282828
      dark0_soft  = "#32302f"; # #32302f
      dark1       = "#3c3836"; # #3c3836
      dark2       = "#504945"; # #504945
      dark3       = "#665c54"; # #665c54
      dark4       = "#7c6f64"; # #7c6f64
      
      # Light colors
      light0_hard = "#f9f5d7"; # #f9f5d7
      light0      = "#fbf1c7"; # #fbf1c7
      light0_soft = "#f2e5bc"; # #f2e5bc
      light1      = "#ebdbb2"; # #ebdbb2
      light2      = "#d5c4a1"; # #d5c4a1
      light3      = "#bdae93"; # #bdae93
      light4      = "#a89984"; # #a89984
      
      # Bright colors
      bright_red     = "#fb4934"; # #fb4934
      bright_green   = "#b8bb26"; # #b8bb26
      bright_yellow  = "#fabd2f"; # #fabd2f
      bright_blue    = "#83a598"; # #83a598
      bright_purple  = "#d3869b"; # #d3869b
      bright_aqua    = "#8ec07c"; # #8ec07c
      bright_orange  = "#fe8019"; # #fe8019
      
      # Normal colors
      neutral_red    = "#cc241d"; # #cc241d
      neutral_green  = "#98971a"; # #98971a
      neutral_yellow = "#d79921"; # #d79921
      neutral_blue   = "#458588"; # #458588
      neutral_purple = "#b16286"; # #b16286
      neutral_aqua   = "#689d6a"; # #689d6a
      neutral_orange = "#d65d0e"; # #d65d0e
      
      # Faded colors
      faded_red      = "#9d0006"; # #9d0006
      faded_green    = "#79740e"; # #79740e
      faded_yellow   = "#b57614"; # #b57614
      faded_blue     = "#076678"; # #076678
      faded_purple   = "#8f3f71"; # #8f3f71
      faded_aqua     = "#427b58"; # #427b58
      faded_orange   = "#af3a03"; # #af3a03
    };
    
    # Semantic color mappings
    semantic = {
      # Base colors
      background = config.theme.colors.gruvbox.dark0;
      foreground = config.theme.colors.gruvbox.light1;
      
      # Cursor
      cursor = config.theme.colors.gruvbox.neutral_blue;
      cursor_text = config.theme.colors.gruvbox.dark0;
      
      # Selection
      selection = config.theme.colors.gruvbox.neutral_blue;
      selection_text = config.theme.colors.gruvbox.light1;
      
      # UI elements
      border = config.theme.colors.gruvbox.dark2;
      active_border = config.theme.colors.gruvbox.neutral_blue;
      inactive_border = config.theme.colors.gruvbox.dark4;
      
      # Text variations
      text_primary = config.theme.colors.gruvbox.light1;
      text_secondary = config.theme.colors.gruvbox.light2;
      text_muted = config.theme.colors.gruvbox.light4;
      
      # Status colors
      error = config.theme.colors.gruvbox.neutral_red;
      warning = config.theme.colors.gruvbox.neutral_yellow;
      info = config.theme.colors.gruvbox.neutral_blue;
      success = config.theme.colors.gruvbox.neutral_green;
    };
    
    # Terminal colors (16-color palette)
    terminal = {
      # Normal colors
      color0  = config.theme.colors.gruvbox.dark0;    # black
      color1  = config.theme.colors.gruvbox.neutral_red;    # red
      color2  = config.theme.colors.gruvbox.neutral_green;  # green
      color3  = config.theme.colors.gruvbox.neutral_yellow; # yellow
      color4  = config.theme.colors.gruvbox.neutral_blue;   # blue
      color5  = config.theme.colors.gruvbox.neutral_purple; # magenta
      color6  = config.theme.colors.gruvbox.neutral_aqua;   # cyan
      color7  = config.theme.colors.gruvbox.light4;    # white
      
      # Bright colors
      color8  = config.theme.colors.gruvbox.dark3;    # bright black
      color9  = config.theme.colors.gruvbox.bright_red;    # bright red
      color10 = config.theme.colors.gruvbox.bright_green;  # bright green
      color11 = config.theme.colors.gruvbox.bright_yellow; # bright yellow
      color12 = config.theme.colors.gruvbox.bright_blue;   # bright blue
      color13 = config.theme.colors.gruvbox.bright_purple; # bright magenta
      color14 = config.theme.colors.gruvbox.bright_aqua;   # bright cyan
      color15 = config.theme.colors.gruvbox.light1;    # bright white
    };
  };
}