# Justfile for NixOS with nh - Minimal and focused

# === NH COMMANDS (Recommended) ===

# Rebuild NixOS system with visualization
switch:
    nh os switch .

# Rebuild Home Manager with visualization  
home:
    nh home switch .

# Rebuild both system and home
all:
    nh os switch . && nh home switch .

# Update and rebuild
update:
    nh os switch --update .

# Clean all generations
clean:
    nh clean all

# Search packages
search package:
    nh search {{package}}

# === LEGACY COMMANDS (Backup) ===

# Traditional rebuild (without nh)
legacy-switch:
    sudo nixos-rebuild switch --flake .#nixos

legacy-home:
    home-manager switch --flake .#mohammed

# === UTILITIES ===

# System information
info:
    fastfetch

# Update flake inputs only
update-flake:
    nix flake update

# Development quality check
quality:
    nixfmt . && statix check . && deadnix .