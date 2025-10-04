# Justfile for NixOS/Home Manager commands

# === CORE COMMANDS ===

# Switch Home Manager configuration
home-switch:
    nix run .#home-manager -- switch --flake .#mohammed

# Switch NixOS configuration
nixos-switch:
    nix run .#rebuild

# Update flake inputs
update:
    nix flake update

# Build Home Manager without switching
home-build:
    nix build .#homeConfigurations.mohammed.activationPackage

# Build NixOS without switching
nixos-build:
    nix build .#nixosConfigurations.nixos.config.system.build.toplevel

# Clean up old generations
clean:
    sudo nix-collect-garbage -d
    nix-collect-garbage -d

# Show news
news:
    nix run .#home-manager -- news

# === DEVELOPMENT UTILITIES ===

# Format Nix files
format:
    nixfmt .

# Lint Nix files
lint:
    statix check .

# Check for dead code
dead:
    deadnix .

# Full code quality check
quality:
    just format && just lint && just dead

# Check flake
check:
    nix flake check

# Dry run build (check for errors)
dry-run:
    nix build .#nixosConfigurations.nixos.config.system.build.toplevel --dry-run

# === MONITORING ===

# Show system information
info:
    fastfetch

# Show system resources
top:
    btop

# Show Nix store statistics
store-stats:
    @echo "Nix store size: $(du -sh /nix/store | cut -f1)"
    @echo "Active generations: $(sudo nix-env --list-generations --profile /nix/var/nix/profiles/system | wc -l)"
    @echo "Home generations: $(nix-env --list-generations --profile /nix/var/nix/profiles/per-user/mohammed/home-manager | wc -l)"

# Show build performance metrics
build-stats:
    @echo "Last NixOS rebuild time:"
    journalctl -u nixos-rebuild --since "1 day ago" | grep "finished" | tail -1

# === QUICK ACTIONS ===

# Quick rebuild (skip garbage collection)
quick-rebuild:
    sudo nixos-rebuild switch --flake .#nixos --option eval-cache false

# Quick Home Manager rebuild
quick-hm:
    home-manager switch --flake .#mohammed --option eval-cache false

# Update only specific inputs
update-hyprland:
    nix flake update --update-input hyprland

update-nixpkgs:
    nix flake update --update-input nixpkgs

# Search packages
search package:
    nix search nixpkgs {{package}}

# Get package info
info-pkg package:
    nix eval --raw nixpkgs#{{package}}.meta.description

# === CLEANUP ===

# Clean up specific package
clean-pkg package:
    nix store delete --ignore-liveness $(nix path-info nixpkgs#{{package}})

# Clean up old generations (keep last 5)
clean-generations:
    sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +5
    nix-env --profile /nix/var/nix/profiles/per-user/mohammed/home-manager --delete-generations +5

# Clean up unused packages
clean-orphans:
    nix store gc --optimize

# === BACKUP AND RESTORATION ===

# Create backup of current configuration
backup:
    @echo "Creating backup of current configuration..."
    mkdir -p backup-$(date +%Y%m%d-%H%M%S)
    cp -r flake.nix backup-$(date +%Y%m%d-%H%M%S)/
    cp -r hosts/laptop/configuration.nix backup-$(date +%Y%m%d-%H%M%S)/
    cp -r hosts/laptop/home.nix backup-$(date +%Y%m%d-%H%M%S)/
    cp -r nixos/nix.nix backup-$(date +%Y%m%d-%H%M%S)/
    @echo "Backup created: backup-$(date +%Y%m%d-%H%M%S)"

# Test configuration without switching
test:
    sudo nixos-rebuild test --flake .#nixos

# === MAINTENANCE ===

# Full maintenance routine
maintenance:
    just update
    just clean-generations
    just clean-orphans
    @echo "Maintenance completed"

# Check system health
health:
    just quality
    just check
    just store-stats

# === UNIFIED REBUILD COMMANDS ===

# All-in-one rebuild (NixOS + Home Manager)
all-rebuild:
    just nixos-switch && just home-switch

# All-in-one build (NixOS + Home Manager) without switching
all-build:
    just nixos-build && just home-build

# All-in-one test (NixOS test + Home Manager build)
all-test:
    sudo nixos-rebuild test --flake .#nixos && just home-build

# All-in-one quick rebuild (skip garbage collection)
all-quick:
    just quick-rebuild && just quick-hm

# All-in-one update and rebuild
all-update-rebuild:
    just update && just all-rebuild

# All-in-one maintenance (update + clean + rebuild)
all-maintenance:
    just maintenance && just all-rebuild

# Rebuild with rollback safety
all-safe-rebuild:
    @echo "Creating safety backup before rebuild..."
    mkdir -p backup-$(date +%Y%m%d-%H%M%S)
    cp -r flake.nix backup-$(date +%Y%m%d-%H%M%S)/
    cp -r hosts/laptop/configuration.nix backup-$(date +%Y%m%d-%H%M%S)/
    cp -r hosts/laptop/home.nix backup-$(date +%Y%m%d-%H%M%S)/
    @echo "Backup created: backup-$(date +%Y%m%d-%H%M%S)"
    @echo "Starting rebuild..."
    just all-rebuild

# Rebuild specific components with flags
all-rebuild-home-only:
    just home-switch

all-rebuild-nixos-only:
    just nixos-switch

# Rebuild with verbose output
all-verbose:
    @echo "Starting verbose rebuild..."
    sudo nixos-rebuild switch --flake .#nixos --verbose --show-trace && \
    nix run .#home-manager -- switch --flake .#mohammed --verbose --show-trace

# Rebuild with performance monitoring
all-monitored:
    @echo "Starting monitored rebuild..."
    @echo "Start time: $(date)"
    time just all-rebuild
    @echo "End time: $(date)"

# Check differences before rebuild
all-diff:
    @echo "Checking for configuration differences..."
    git diff -- flake.nix hosts/laptop/configuration.nix hosts/laptop/home.nix || echo "No changes detected"

# Rebuild only if changes detected
all-smart-rebuild:
    @echo "Checking for changes..."
    if git diff --quiet -- flake.nix hosts/laptop/configuration.nix hosts/laptop/home.nix; then \
        echo "No changes detected, skipping rebuild."; \
    else \
        echo "Changes detected, starting rebuild..."; \
        just all-rebuild; \
    fi