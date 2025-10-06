# System-level optimizations for NixOS
{
  config,
  lib,
  pkgs,
  ...
}:
{
  # Enhanced binary cache configuration
  nix.settings = {
    # Additional binary caches for faster builds
    substituters = [
      "https://cache.nixos.org"
      "https://devenv.cachix.org"
      "https://nix-gaming.cachix.org"
      "https://nixpkgs-wayland.cachix.org"
      "https://cache.iog.io"
    ];

    trusted-public-keys = [
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuib0v3DEw6K6pKbr8g66DMxBH8="
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9U0g9BbucHz6FNNL8Q="
      "nixpkgs-wayland.cachix.org-1:3lwxaWLxG2zGZ6gGJ9RcFp9ygJGD4R9jVNIA/CZ4X7Y="
      "hydra.iohk.io:f/Ea+s+dFdN+3Y/G+FDgSq+a5NEWhJGzdjvKNGv0/EQ="
    ];
  };

  # Additional system packages for optimization
  environment.systemPackages = with pkgs; [
    # System monitoring and optimization
    nvtopPackages.full
    btop
    iotop
    # Build optimization
    cachix
    # Disk optimization
    btrfs-progs
    # Network optimization
    mtr
    # Compression
    zstd
    # System cleanup
    bleachbit
  ];

  # Systemd optimizations
  systemd.extraConfig = ''
    [Manager]
    DefaultTimeoutStartSec=10s
    DefaultTimeoutStopSec=10s
    DefaultTimeoutAbortSec=10s
    DefaultCPUAccounting=true
    DefaultMemoryAccounting=true
    DefaultIOAccounting=true
  '';

  # Additional kernel optimizations
  boot.kernel.sysctl = {
    # Network optimization
    "net.core.rmem_max" = 134217728;
    "net.core.wmem_max" = 134217728;
    "net.ipv4.tcp_rmem" = "4096 65536 134217728";
    "net.ipv4.tcp_wmem" = "4096 65536 134217728";

    # File system optimization
    "vm.dirty_ratio" = 15;
    "vm.dirty_background_ratio" = 5;
    "vm.vfs_cache_pressure" = 50;
  };

  # Additional services for optimization
  systemd.tmpfiles.rules = [
    "d /tmp 1777 root root 7d"
    "d /var/tmp 1777 root root 7d"
  ];

  services = {
    # Auto-cleanup for journal logs
    journald.extraConfig = ''
      SystemMaxUse=500M
      RuntimeMaxUse=50M
      MaxFileSec=1week
    '';

    # Enhanced earlyoom configuration
    earlyoom = {
      enable = true;
      enableNotifications = lib.mkDefault false;
      freeMemThreshold = lib.mkDefault 5;
      freeSwapThreshold = lib.mkDefault 10;
      extraArgs = lib.mkDefault [
        "--prefer"
        "(^chrome$|^firefox$|^electron$)"
      ];
    };
  };
}
