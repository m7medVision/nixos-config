# Fzf is a general-purpose command-line fuzzy finder.
{
  config,
  lib,
  ...
}: let
  s = if builtins.hasAttr "stylix" config then config.stylix else config.lib.stylix;
  accent = "#" + s.colors.base0D;
  foreground = "#" + s.colors.base05;
  muted = "#" + s.colors.base03;
in {
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    colors = lib.mkForce {
      "fg+" = accent;
      "bg+" = "-1";
      "fg" = foreground;
      "bg" = "-1";
      "prompt" = muted;
      "pointer" = accent;
    };
    defaultOptions = [
      "--margin=1"
      "--layout=reverse"
      "--border=none"
      "--info='hidden'"
      "--header=''"
      "--prompt='/ '"
      "-i"
      "--no-bold"
    ];
  };
}
