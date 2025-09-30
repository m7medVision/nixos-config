# Fuzzel is a Wayland-native application launcher
{ lib, ... }: {
  programs.fuzzel = {
    enable = true;
    settings = lib.mkForce {
      main = {
        terminal = "kitty";
        layer = "overlay";
      };
      colors = {
        background = "1e1e2eff";
        text = "cdd6f4ff";
        match = "f38ba8ff";
        selection = "585b70ff";
        selection-text = "cdd6f4ff";
        border = "f38ba8ff";
      };
      border = {
        width = 2;
        radius = 10;
      };
    };
  };
}