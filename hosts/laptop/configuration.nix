{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    # Hardware-specific
    ./hardware-configuration.nix
    ./variables.nix

    # Core system modules
    ../../nixos/security.nix
    ../../nixos/performance.nix
    ../../nixos/nix.nix
    ../../nixos/nvidia.nix
    ../../nixos/audio.nix
    ../../nixos/bluetooth.nix
    ../../nixos/fonts.nix
    ../../nixos/home-manager.nix
    ../../nixos/systemd-boot.nix
    ../../nixos/sddm.nix
    ../../nixos/users.nix
    ../../nixos/utils.nix
    ../../nixos/tailscale.nix
    ../../nixos/hyprland.nix

  ];

  # Home Manager integration
  home-manager.users."${config.var.username}" = import ./home.nix;

  # System version
  system.stateVersion = "25.05";
}
