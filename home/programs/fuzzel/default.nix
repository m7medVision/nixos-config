# Fuzzel is a Wayland-native application launcher
{ config, lib, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = lib.mkForce {
      main = {
        terminal = "kitty";
        layer = "overlay";
      };
      colors = config.theme.colors.fuzzelColors config.theme.colors;
      border = {
        width = 2;
        radius = config.theme.rounding;
      };
    };
  };
}
