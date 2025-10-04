# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a NixOS and Home Manager configuration repository called "Nixy" focused on Hyprland Wayland ecosystem with performance optimization and security hardening. It uses flake-based configuration with modular architecture.

## Key Architecture

- **Flake-based system**: Uses `flake.nix` as entry point with inputs for nixpkgs, hyprland, home-manager, stylix, etc.
- **Host-based configuration**: Main configs in `hosts/laptop/` with `configuration.nix` (system) and `home.nix` (user)
- **Modular structure**: 
  - `nixos/` - System modules (nix.nix, security.nix, performance.nix, etc.)
  - `home/` - Home Manager modules (programs/, scripts/, system/)
  - `profiles/` - Optimization profiles
  - `themes/` - Theme configurations

## Common Development Commands

### Core Rebuild Commands
```bash
just nixos-switch      # Rebuild NixOS system
just home-switch       # Rebuild Home Manager configuration
just all-rebuild       # Rebuild both NixOS and Home Manager
just quick-rebuild     # Quick rebuild (skip garbage collection)
```

### Development Utilities
```bash
just quality           # Format, lint, and check for dead code
just format            # Format Nix files with nixfmt
just lint              # Lint with statix
just dead              # Check for dead code with deadnix
just check             # Check flake validity
```

### Testing and Building
```bash
just dry-run           # Check for errors without building
just test              # Test configuration without switching
just all-test          # Test both NixOS and Home Manager
```

### Updates and Maintenance
```bash
just update            # Update flake inputs
just clean             # Clean up old generations
just maintenance       # Full maintenance routine
```

## Configuration Management

### Adding System Packages
Edit `hosts/laptop/configuration.nix`:
```nix
environment.systemPackages = with pkgs; [
  # Add packages here
];
```

### Adding Home Packages
Edit `hosts/laptop/home.nix`:
```nix
home.packages = with pkgs; [
  # Add packages here
];
```

### Custom Variables
Use `hosts/laptop/variables.nix` for host-specific settings that can be accessed via `config.var.*` in other modules.

### Creating New Modules
- System modules: Create in `nixos/` and import in `hosts/laptop/configuration.nix`
- Home modules: Create in `home/programs/` or `home/system/` and import in `hosts/laptop/home.nix`

## Important Files

- `flake.nix` - Main flake definition with outputs
- `hosts/laptop/configuration.nix` - System configuration
- `hosts/laptop/home.nix` - Home Manager configuration  
- `hosts/laptop/variables.nix` - Host-specific variables
- `Justfile` - Command shortcuts and utilities
- `nixos/nix.nix` - Nix settings and optimizations
- `themes/` - Theme configurations (catppuccin, gruvbox, etc.)

## Special Features

- **Dual configurations**: Standard and optimized versions available
- **Performance optimizations**: Multi-core builds, binary caches, zram compression
- **Security hardening**: AppArmor, firewall, memory protection
- **Hyprland ecosystem**: Latest Hyprland from source with comprehensive configuration
- **Stylix integration**: Theme management system

## Testing Changes

Always run `just quality` and `just check` before committing changes. Use `just all-test` to test both system and home configurations.