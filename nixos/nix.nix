# Optimized Nix configuration for NixOS
{
  config,
  inputs,
  pkgs,
  lib,
  ...
}:
let
  autoGarbageCollector = config.var.autoGarbageCollector;
in
{
  # Nix package manager settings
  nix = {
    # Use flake registry
    registry = lib.mkForce (lib.mapAttrs (_: value: { flake = value; }) inputs);

    # Legacy Nix path
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    channel.enable = false;

    # Optimized settings
    settings = {
      download-buffer-size = "262144000";
      auto-optimise-store = true;
      sandbox = true;
      # Use all available cores
      cores = 0;
      # Maximum number of concurrent downloads
      max-jobs = "auto";
      # Build sandboxing
      sandbox-fallback = false;
      # Trusted users
      trusted-users = [
        "root"
        "@wheel"
      ];
      # Binary substitution
      substituters = [
        "https://cache.nixos.org"
        "https://hyprland.cachix.org"
        "https://nix-community.cachix.org"
        "https://numtide.cachix.org"
        "https://vicinae.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPSQIYyN6RSbwA="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "numtide.cachix.org-1:2ps1kLBUWjxIneOy1Ik6cQjb41X0iXVXeHigGmycPPE="
        "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
      ];
    };

    # Experimental features
    extraOptions = ''
      experimental-features = nix-command flakes
      warn-dirty = false
      keep-outputs = true
      keep-derivations = true
    '';

    # Garbage collection
    gc = {
      automatic = autoGarbageCollector;
      persistent = true;
      dates = "weekly";
      options = lib.concatStringsSep " " [
        "--delete-older-than 7d"
        "--delete-generations +5" # Keep at most 5 generations
      ];
    };

    # Build optimization
    daemonCPUSchedPolicy = "batch";
    daemonIOSchedClass = "idle";
  };

  # Nixpkgs configuration
  nixpkgs = {
    config = {
      allowUnfree = true;
      allowUnsupportedSystem = false;
      # Enable optimizations
      packageOverrides = pkgs: {
        # Performance optimizations for commonly used packages
        # Example: optimized Firefox if needed
      };
    };
  };

  # System-wide environment variables for Nix
  environment.variables = {
    NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
  };

  # Development tools for Nix
  environment.systemPackages = with pkgs; [
    nixfmt-rfc-style # Nix formatter
    nil # Nix language server
    statix # Nix static analysis
    deadnix # Find dead code in Nix
  ];

  # Systemd optimization for Nix daemon
  systemd.services.nix-daemon = {
    serviceConfig = {
      # Reduce priority to avoid system impact
      Nice = 10;
      IOSchedulingClass = "idle";
    };
  };
}
