# Fzf is a general-purpose command-line fuzzy finder.
{
  config,
  lib,
  ...
}:
{
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    colors = {
      "fg+" = "#89b4fa";
      "bg+" = "-1";
      "fg" = "#cdd6f4";
      "bg" = "-1";
      "prompt" = "#6c7086";
      "pointer" = "#89b4fa";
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
