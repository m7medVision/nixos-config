# Nixy - Unified Hyprland Ecosystem Configuration

A highly optimized, modular NixOS and Home Manager configuration focused on Hyprland Wayland ecosystem with performance optimization and security hardening.

## 🏗️ Architecture Overview

### Structure
```
.
├── flake.nix                    # Main flake definition
├── Justfile                     # Command utilities and shortcuts
├── hosts/
│   └── laptop/
│       ├── configuration.nix    # System configuration
│       ├── home.nix            # Home Manager configuration
│       ├── variables.nix       # User-defined variables
│       └── hardware-configuration.nix  # Hardware-specific config
├── nixos/                      # NixOS system modules
│   ├── nix.nix                # Nix settings and optimization
│   ├── security.nix           # Security hardening
│   ├── performance.nix        # Performance optimizations
│   └── ...                    # Other system modules
├── home/                       # Home Manager modules
│   ├── programs/              # Application configurations
│   ├── scripts/               # Custom scripts
│   └── system/                # System services configuration
└── profiles/                   # Optimization profiles
    ├── optimized/             # System-level optimizations
    └── home-optimized/        # Home-level optimizations
```

## 🚀 Key Features

### Performance Optimizations
- **Multi-core parallel builds** with automatic CPU detection
- **Binary cache optimization** with multiple caches (Hyprland, Nix Community, etc.)
- **Zram compression** for better memory utilization
- **Kernel parameter tuning** for desktop performance
- **Systemd optimization** with reduced timeouts and resource limits

### Security Hardening
- **AppArmor integration** (configurable)
- **Firewall configuration** with Tailscale support
- **Memory protection** against common attacks
- **Secure sudo configuration** with password authentication
- **Auto-update security patches** (configurable)

### Development Environment
- **Complete toolchain** for Go, Node.js, Python, Rust
- **Integrated development tools** (Neovim, VSCode, Git)
- **Direnv integration** for per-project environments
- **Package management utilities** (Cargo, npm, pip)

### Hyprland Ecosystem
- **Latest Hyprland** from source with submodules
- **Comprehensive configuration** for waybar, hyprlock, hyprpaper
- **Split monitor workspaces** support
- **Optimized for Wayland** with native applications

## 📋 System Requirements

- **OS**: NixOS 25.05 or later
- **Architecture**: x86_64-linux
- **GPU**: NVIDIA support included (AMD/Intel also supported)
- **Memory**: 8GB+ recommended (16GB for development)
- **Storage**: SSD recommended for optimal performance

## 🛠️ Installation

### Prerequisites
```bash
# Ensure NixOS is installed with flakes enabled
sudo nixos-rebuild switch --option experimental-features "nix-command flakes"
```

### Initial Setup
1. **Clone the repository**:
```bash
git clone <your-repo-url> ~/.config/nixos
cd ~/.config/nixos
```

2. **Generate hardware configuration** (if not present):
```bash
sudo nixos-generate-config --dir ~/.config/nixos/hosts/laptop
```

3. **Update variables** in `hosts/laptop/variables.nix`:
   - Username and email
   - Keyboard layout
   - Timezone and locale

4. **Build and switch**:
```bash
just nixos-switch
just home-switch
```

## 📖 Usage Guide

### Daily Commands
```bash
# Rebuild system
just nixos-switch

# Rebuild home configuration
just home-switch

# Quick rebuild (no optimization)
just quick-rebuild
just quick-hm

# Update flake inputs
just update

# Clean up old generations
just clean
```

### Development Commands
```bash
# Format Nix files
just format

# Lint configuration
just lint

# Check for dead code
just dead

# Full quality check
just quality

# Check flake validity
just check
```

### Monitoring Commands
```bash
# Show system information
just info

# Monitor system resources
just top

# Show Nix store statistics
just store-stats

# Show build performance
just build-stats
```

### Package Management
```bash
# Search packages
just search <package-name>

# Get package information
just info <package-name>

# Update specific inputs
just update-hyprland
just update-nixpkgs
```

## ⚡ Optimized Configurations

Two configurations are available:

### Standard Configuration (`nixos`, `mohammed`)
- Balanced performance and stability
- Standard binary caches
- Basic optimizations

### Optimized Configuration (`nixos-optimized`, `mohammed-optimized`)
- Maximum performance tuning
- Extended binary cache network
- Additional system monitoring tools
- Aggressive cleanup schedules
- Kernel and network optimizations

### Using Optimized Configuration
```bash
# Test optimized configuration
just test-optimized

# Switch to optimized configuration
just nixos-switch-optimized
just home-switch-optimized

# Compare build sizes
just compare
```

## 🔧 Customization

### Adding New Packages

#### System Packages
Edit `hosts/laptop/configuration.nix`:
```nix
environment.systemPackages = with pkgs; [
  # Add packages here
];
```

#### Home Packages
Edit `hosts/laptop/home.nix`:
```nix
home.packages = with pkgs; [
  # Add packages here
];
```

### Creating New Modules

#### System Module
Create `nixos/mymodule.nix`:
```nix
{ config, pkgs, ... }: {
  # Module configuration
}
```

Import in `hosts/laptop/configuration.nix`:
```nix
imports = [
  # ... other modules
  ../../nixos/mymodule
];
```

#### Home Module
Create `home/programs/myprogram/default.nix`:
```nix
{ config, pkgs, ... }: {
  # Home Manager configuration
}
```

Import in `hosts/laptop/home.nix`:
```nix
imports = [
  # ... other modules
  ../../home/programs/myprogram
];
```

### Custom Variables

Edit `hosts/laptop/variables.nix`:
```nix
config.var = {
  # Add custom variables
  myCustomSetting = "value";
};
```

Access in other modules:
```nix
# System modules
config.var.myCustomSetting

# Home modules
config.var.myCustomSetting
```

## 🔄 Migration from Standard NixOS

### Step-by-Step Migration

1. **Backup current configuration**:
```bash
just backup
```

2. **Test new configuration**:
```bash
just dry-run
just test-optimized
```

3. **Switch to optimized version**:
```bash
just nixos-switch-optimized
just home-switch-optimized
```

4. **Verify functionality**:
```bash
just quality
just check
```

### Rolling Back
```bash
just rollback
just nixos-switch
just home-switch
```

## 🐛 Troubleshooting

### Common Issues

#### Build Failures
```bash
# Clear evaluation cache
just dry-run

# Update inputs
just update

# Check for syntax errors
just lint
just dead
```

#### Performance Issues
```bash
# Monitor system resources
just top

# Check Nix store size
just store-stats

# Clean up old generations
just clean-generations
```

#### Home Manager Issues
```bash
# Check Home Manager news
just news

# Debug Home Manager
home-manager --impure --show-trace switch --flake .#mohammed
```

### Getting Help

- **Check logs**: `journalctl -u nixos-rebuild`
- **Verbose rebuild**: `nixos-rebuild switch --verbose --show-trace`
- **Home Manager debug**: `home-manager --show-trace switch`

## 📚 Resources

### Documentation
- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Hyprland Wiki](https://wiki.hyprland.org/)

### Community
- [NixOS Discourse](https://discourse.nixos.org/)
- [NixOS Matrix](https://matrix.to/#/#nixos:matrix.org)
- [Hyprland Discord](https://discord.gg/hQ9XvMUjjr)

### Useful Tools
- [Nix Package Search](https://search.nixos.org/packages)
- [NixOS Options](https://search.nixos.org/options)
- [Home Manager Options](https://nix-community.github.io/home-manager/options.html)

## 🤝 Contributing

### Style Guidelines
- Use `nixfmt-rfc-style` for formatting
- Run `statix check` for linting
- Remove dead code with `deadnix`
- Document custom options

### Testing Changes
```bash
# Full quality check
just quality

# Test both configurations
just build-all

# Check for issues
just check
```

## 📄 License

This configuration is provided as-is for educational and personal use. Feel free to adapt and modify according to your needs.

## 🔄 Updates and Maintenance

### Regular Maintenance
```bash
# Weekly updates
just update
just nixos-switch
just home-switch

# Monthly cleanup
just clean
just clean-generations
```

### Security Updates
Monitor security advisories and update promptly:
```bash
# Update Nixpkgs to latest stable
just update-nixpkgs
just nixos-switch
```

---

**Built with ❤️ for the NixOS community**