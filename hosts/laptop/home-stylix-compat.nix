{ lib, ... }:
let
  defaultStylix = {
    fonts = {
      serif = {
        name = "Noto Serif";
        family = "Noto Serif";
        sizes = {
          desktop = 12;
        };
      };
      sansSerif = "Noto Sans";
      sizes = {
        desktop = 12;
      };
    };
    colors = {
      base00 = "282828";
      base01 = "3c3836";
      base03 = "7c6f64";
      base05 = "ebdbb2";
      base0D = "458588";
    };
    image = ../../../wallpapers/linuxbg.png;
  };
in
{
  options.stylix = lib.mkOption {
    type = lib.types.attrs;
    default = defaultStylix;
    description = "Compatibility defaults for stylix theme options";
  };

  config = {
    stylix = lib.mkDefault (
      defaultStylix
      // {
        enable = true;
        homeManagerIntegration.autoImport = true;
      }
    );
    lib = {
      stylix = lib.mkForce defaultStylix;
    };
  };
}
