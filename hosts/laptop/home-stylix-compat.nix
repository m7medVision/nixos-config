{ config, pkgs, ... }:
{
  options.stylix.enable = mkEnableOption "Enable stylix compatibility";

  config = {
    stylix = {
      enable = true;
      fonts = {
        serif = {
          name = "Noto Serif";
          family = "Noto Serif";
          sizes = { desktop = 12; }; 
        };
        sansSerif = "Noto Sans";
        sizes = { desktop = 12; };
      };
      colors = {
        base00 = "282828";
        base01 = "3c3836";
        base03 = "7c6f64";
        base05 = "ebdbb2";
        base0D = "458588";
      };
      image = "cat-watching-the-star_pixelart_purple_static.png";
    };
  };
}
