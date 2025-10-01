# Justfile for NixOS/Home Manager commands

# Switch Home Manager configuration
home-switch:
    nix run .#home-manager -- switch --flake .#mohammed

# Switch NixOS configuration
nixos-switch:
    sudo nixos-rebuild switch --flake .#mohammed

# Update flake inputs
update:
    nix flake update

# Build Home Manager without switching
home-build:
    nix build .#homeConfigurations.mohammed.activationPackage

# Build NixOS without switching
nixos-build:
    nix build .#nixosConfigurations.mohammed.config.system.build.toplevel

# Clean up old generations
clean:
    sudo nix-collect-garbage -d
    nix-collect-garbage -d

# Show news
news:
    nix run .#home-manager -- news