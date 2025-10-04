{ lib }:
let
  # Import all library functions
  colors = import ./colors.nix { inherit lib; };
  theme-utils = import ./theme-utils.nix { inherit lib; };
in
{
  inherit colors theme-utils;
  
  # Enhanced theme library
  theme = colors // theme-utils;
}