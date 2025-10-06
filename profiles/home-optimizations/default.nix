# Home Manager optimizations for user environment
{
  config,
  pkgs,
  lib,
  ...
}:
{
  # Optimized home packages
  home.packages = with pkgs; [
    # Development optimization
    # Build acceleration
    watchexec
    entr
    # Code analysis and optimization
    tokei
    hyperfine
    # Package management
    nix-tree
    nix-prefetch-git
    # File management
    fd
    ripgrep
    # Performance monitoring
    procs
    bandwhich
    # System optimization tools
    auto-cpufreq
    tlp
  ];

  # Enhanced shell configuration for optimization
  programs.bash.initExtra = lib.mkAfter ''
    # Performance optimization aliases
    alias rebuild-fast="sudo nixos-rebuild switch --flake ${config.var.configDirectory}#nixos --option eval-cache false"
    alias hm-rebuild-fast="home-manager switch --flake ${config.var.configDirectory}#mohammed --option eval-cache false"

    # System monitoring aliases
    alias top-procs="procs --sortd cpu"
    alias top-mem="procs --sortd memory"
    alias monitor-network="bandwhich"

    # Development optimization aliases
    alias find-large="find . -type f -size +100M 2>/dev/null | sort -rh | head -20"
    alias optimize-branches="git branch --merged | grep -v '\\(main\\|master\\|develop\\)' | xargs git branch -d 2>/dev/null || true"
  '';

  # Enhanced direnv configuration
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv = {
      enable = true;
    };
  };

  # Optimized user services
  systemd.user = {
    # Auto-optimization service
    services.optimize-home = {
      Unit = {
        Description = "Optimize home directory";
        After = "graphical-session.target";
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.findutils}/bin/find ${config.home.homeDirectory} -name '*.log' -mtime +7 -delete";
        ExecStartPost = "${pkgs.findutils}/bin/find ${config.home.homeDirectory}/.cache -type f -mtime +3 -delete";
      };
    };

    # Periodic optimization timer
    timers.optimize-home = {
      Unit = {
        Description = "Run home optimization daily";
      };
      Timer = {
        OnCalendar = "daily";
        Persistent = true;
      };
      Install.WantedBy = [ "timers.target" ];
    };

    # Service cleanup for development processes
    services.cleanup-dev-processes = {
      Unit = {
        Description = "Cleanup stray development processes";
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.procps}/bin/pkill -f 'node.*dev' --older-than 1h || true";
        ExecStartPost = "${pkgs.bash}/bin/bash -c '${pkgs.procps}/bin/pkill -f \"cargo run\" --older-than 1h || true; ${pkgs.procps}/bin/pkill -f \"npm.*start\" --older-than 1h || true'";
      };
    };

    timers.cleanup-dev-processes = {
      Unit = {
        Description = "Run development process cleanup hourly";
      };
      Timer = {
        OnCalendar = "hourly";
        Persistent = true;
      };
      Install.WantedBy = [ "timers.target" ];
    };
  };

  # Session variables for optimization
  home.sessionVariables = {
    # Faster application startup
    LD_PRELOAD = "${pkgs.lib.optionalString (pkgs.stdenv.isLinux) pkgs.libGL}/lib/libGL.so.1";
    # Reduce terminal latency
    TERM = "xterm-256color";
    # Optimize cargo builds
    CARGO_TARGET_DIR = "${config.home.homeDirectory}/.cargo-target";
    # Optimize Go builds
    GOCACHE = "${config.home.homeDirectory}/.cache/go-build";
    GOMODCACHE = "${config.home.homeDirectory}/.cache/go-mod";
  };

  # File optimization
  home.file.".cargo/config.toml".text = ''
    [build]
    # Use all available cores
    jobs = 0

    [net]
    # Faster dependency fetching
    git-fetch-with-cli = true
  '';

  # Git optimization
  programs.git.extraConfig = {
    fetch = {
      # Faster fetch operations
      prune = true;
      pruneTags = true;
    };
    gc = {
      # Automatic garbage collection
      auto = true;
      autoDetach = false;
    };
  };
}
