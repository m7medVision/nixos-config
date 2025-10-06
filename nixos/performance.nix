# Performance optimization configuration for NixOS
{
  config,
  pkgs,
  lib,
  ...
}:
{
  # Kernel optimizations
  boot = {
    # Use latest available kernel
    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

    # Kernel parameters for performance
    kernelParams = [
      # Memory management
      "vm.swappiness=10"
      "vm.vfs_cache_pressure=50"
      # I/O scheduler
      "elevator=deadline"
      # Power management
      "pcie_aspm=performance"
      "mitigations=off" # For performance (remove if security is priority)
    ];

    # Boot loader optimizations
    loader = {
      timeout = 2;
      efi.canTouchEfiVariables = true;
    };
  };

  # File system optimizations
  fileSystems = lib.mkDefault { };

  # System performance settings
  systemd = {
    # Default target optimization
    defaultUnit = lib.mkDefault "graphical.target";

    # Reduce log verbosity
    globalEnvironment = {
      SYSTEMD_LOG_LEVEL = lib.mkDefault "warning";
    };

    # Journal optimization
  };

  # Systemd extra config for performance
  systemd.extraConfig = ''
    [Manager]
    DefaultTimeoutStartSec=10s
    DefaultTimeoutStopSec=10s
    DefaultTimeoutAbortSec=10s
    DefaultLimitNOFILE=1048576
  '';

  services.journald.extraConfig = ''
    Storage=volatile
    RuntimeMaxUse=10%
    SystemMaxUse=100M
  '';

  # Power management
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "performance";
  };

  # Zram for better memory management
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # System monitoring and profiling tools
  environment.systemPackages = with pkgs; [
    htop
    iotop
    nvtopPackages.full
    btop
    linuxKernel.packages.linux_6_12.perf
    strace
    ltrace
  ];

  # System services optimization
  # Auto-cleanup for /tmp
  systemd.tmpfiles.rules = [
    "d /tmp 1777 root root 10d"
  ];

  services = {
    # Enable fstrim for SSDs
    fstrim = {
      enable = true;
      interval = "weekly";
    };

    # System maintenance
    earlyoom = {
      enable = true;
      enableNotifications = false;
      freeMemThreshold = 5;
      freeSwapThreshold = 10;
    };
  };

  # Hardware acceleration
  hardware = {
    # Enable video acceleration - driSupport is now enabled by default

    # CPU frequency scaling
    cpu = {
      intel.updateMicrocode = true;
      amd.updateMicrocode = true;
    };
  };

  # Network optimization
  networking = {
    # DNS optimization
    nameservers = [
      "1.1.1.1" # Cloudflare
      "8.8.8.8" # Google
    ];

    # Use NetworkManager
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
    };
  };

  # Systemd-resolved configuration
  services.resolved = {
    enable = true;
    dnsovertls = "false"; # Set to "true" for DNS over TLS
    fallbackDns = [
      "1.1.1.1"
      "8.8.8.8"
    ];
  };

  # User session optimization
  environment.sessionVariables = {
    # Reduce GTK file chooser load time
    GTK_CSD = "0";
    # Faster terminal
    TERMINFO_DIRS = "/run/current-system/sw/share/terminfo";
  };

  # Development environment optimization
  programs = {
    # Enable zram for builds
    bash.completion.enable = true;
  };

  # System limits are already set in main systemd config

  # Time synchronization
  services.timesyncd = {
    enable = true;
    servers = [
      "0.pool.ntp.org"
      "1.pool.ntp.org"
      "2.pool.ntp.org"
      "3.pool.ntp.org"
    ];
  };
}
