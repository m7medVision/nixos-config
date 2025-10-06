{
  pkgs,
  config,
  inputs,
  lib,
  ...
}:
{
  home.enableNixpkgsReleaseCheck = false;

  imports = [
    ./variables.nix
    ../../themes/gruvbox.nix

    # Programs
    ../../home/programs/kitty
    ../../home/programs/fuzzel
    ../../home/programs/shell
    ../../home/programs/fetch
    ../../home/programs/git
    ../../home/programs/git/signing.nix
    ../../home/programs/lazygit
    ../../home/programs/tailscale

    # Scripts
    ../../home/scripts

    # System configuration
    ../../home/programs/waybar
    ../../home/system/hyprland
    ../../home/system/hyprlock
    ../../home/system/hyprpaper
    ../../home/system/zathura
    ../../home/system/mime
    ../../home/system/udiskie
  ];

  # Home configuration
  home = {
    inherit (config.var) username;
    homeDirectory = "/home/${config.var.username}";

    packages = with pkgs; [
      # Applications
      bitwarden
      mpv
      blanket
      obsidian
      planify
      gnome-clocks
      brave
      nwg-displays

      # Development tools
      go
      bun
      nodejs_22
      python312
      neovim
      jq
      just
      air
      duckdb
      github-cli
      claude-code

      # System utilities
      zip
      unzip
      fastfetch
      pamixer
      brightnessctl
      playerctl
      uv
      dunst

      # Communication
      telegram-desktop

      # Development environment
      vscode

      # Nix utilities
      nh

    ];

    # External configuration
    file.".config/nvim" = {
      source = ../../home/.config/nvim;
      recursive = true;
    };

    # State version
    stateVersion = "25.05";
  };

  # Home Manager
  programs = {
    home-manager.enable = true;

    bash = {
      enable = true;
      initExtra = ''
        # NixOS rebuild aliases
        alias rebuild="sudo nixos-rebuild switch --flake ${config.var.configDirectory}#nixos"
        alias test="sudo nixos-rebuild test --flake ${config.var.configDirectory}#nixos"
        alias hm-switch="home-manager switch --flake ${config.var.configDirectory}#mohammed"
        alias hm-build="home-manager build --flake ${config.var.configDirectory}#mohammed"
        alias gc="sudo nix-collect-garbage -d"
      '';
    };

    # Enable direnv for development
    direnv = {
      enable = true;
      enableBashIntegration = true;
      nix-direnv.enable = true;
    };
  };

  # Session variables
  home.sessionVariables = {
    EDITOR = "nvim";
    BROWSER = "brave";
    TERMINAL = "kitty";
    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_STATE_HOME = "$HOME/.local/state";
  };

  # Vicinae launcher with built-in clipboard management
  services.vicinae = {
    enable = true;
    autoStart = true;
  };
  
  # User services
  systemd.user = {
    services = {
      # Auto-cleanup for development directories
      cleanup-dev = {
        Unit = {
          Description = "Cleanup development directories";
          After = "graphical-session.target";
        };
        Service = {
          Type = "oneshot";
          ExecStart = "${pkgs.findutils}/bin/find ${config.home.homeDirectory}/dev -type d -empty -delete";
        };
      };

      # Dunst notification service
      dunst = {
        Unit = {
          Description = "Dunst notification daemon";
          PartOf = [ "graphical-session.target" ];
        };
        Service = {
          ExecStart = "${pkgs.dunst}/bin/dunst";
          Restart = "on-failure";
        };
        Install.WantedBy = [ "graphical-session.target" ];
      };
    };

    timers = {
      cleanup-dev = {
        Unit = {
          Description = "Run cleanup-dev weekly";
        };
        Timer = {
          OnCalendar = "weekly";
          Persistent = true;
        };
        Install.WantedBy = [ "timers.target" ];
      };
    };
  };
}
