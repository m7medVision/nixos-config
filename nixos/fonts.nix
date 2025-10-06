# Fonts configuration for NixOS
{ pkgs, inputs, ... }:
{
  fonts = {
    packages = with pkgs; [
      roboto
      work-sans
      comic-neue
      source-sans
      comfortaa
      inter
      lato
      lexend
      jost
      dejavu_fonts
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-emoji
      openmoji-color
      twemoji-color-font
      # Nerd Fonts
      pkgs.nerd-fonts.jetbrains-mono
      pkgs.nerd-fonts.fira-code
      # Apple SF Arabic (from apple-fonts flake)
      inputs.apple-fonts.packages.${pkgs.system}.sf-arabic
    ];

    enableDefaultPackages = false;
  };
}
