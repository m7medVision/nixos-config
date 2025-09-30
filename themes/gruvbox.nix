{
  lib,
  pkgs,
  config,
  ...
}: {
  options.theme = lib.mkOption {
    type = lib.types.attrs;
    default = {
      rounding = 17;
      gaps-in = 8;
      gaps-out = 8 * 2;
      active-opacity = 0.97;
      inactive-opacity = 0.94;
      blur = true;
      border-size = 3;
      animation-speed = "fast"; # "fast" | "medium" | "slow"
      fetch = "none"; # "nerdfetch" | "neofetch" | "pfetch" | "none"
      textColorOnWallpaper =
        config.lib.stylix.colors.base01; # Color of the text displayed on the wallpaper (Lockscreen, display manager, ...)

      bar = {
        # Hyprpanel
        position = "top"; # "top" | "bottom"
        transparent = true;
        transparentButtons = false;
        floating = true;
      };
    };
    description = "Theme configuration options";
  };

  config.stylix = {
    enable = true;

    # Gruvbox Dark
    # See https://tinted-theming.github.io/tinted-gallery/ for more schemes
    base16Scheme = {
      base00 = "282828"; # Default Background
      base01 = "3c3836"; # Lighter Background (Used for status bars, line number and folding marks)
      base02 = "504945"; # Selection Background
      base03 = "665c54"; # Comments, Invisibles, Line Highlighting
      base04 = "bdae93"; # Dark Foreground (Used for status bars)
      base05 = "d5c4a1"; # Default Foreground, Caret, Delimiters, Operators
      base06 = "ebddb2"; # Light Foreground (Not often used)
      base07 = "fbf1c7"; # Light Background (Not often used)
      base08 = "fb4934"; # Variables, XML Tags, Markup Link Text, Markup Lists, Diff Deleted
      base09 = "fe8019"; # Integers, Boolean, Constants, XML Attributes, Markup Link Url
      base0A = "fabd2f"; # Classes, Markup Bold, Search Text Background
      base0B = "b8bb26"; # Strings, Inherited Class, Markup Code, Diff Inserted
      base0C = "8ec07c"; # Support, Regular Expressions, Escape Characters, Markup Quotes
      base0D = "83a598"; # Functions, Methods, Attribute IDs, Headings, Accent color
      base0E = "d3869b"; # Keywords, Storage, Selector, Markup Italic, Diff Changed
      base0F = "d65d0e"; # Deprecated, Opening/Closing Embedded Language Tags, e.g. <?php ?>
    };

    cursor = {
      name = "phinger-cursors-light";
      package = pkgs.phinger-cursors;
      size = 20;
    };

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrains Mono Nerd Font";
      };
      sansSerif = {
        package = pkgs.source-sans-pro;
        name = "Source Sans Pro";
      };
      serif = config.stylix.fonts.sansSerif;
      emoji = {
        package = pkgs.noto-fonts-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 13;
        desktop = 13;
        popups = 13;
        terminal = 13;
      };
    };

    polarity = "dark";
    image = pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/anotherhadi/awesome-wallpapers/refs/heads/main/app/static/wallpapers/japan-houses.png";
      sha256 = "sha256-BeTFz+WeulDt5ixg5ni09J439PxMnofWnJz5PGEUgf8=";
    };
  };
}