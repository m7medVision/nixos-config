{
  pkgs,
  config,
  inputs,
  ...
}: {
  imports = [
    # Mostly user-specific configuration
    ./variables.nix

    # Programs
    ../../home/programs/kitty
    ../../home/programs/shell
    ../../home/programs/fetch
    ../../home/programs/git
    ../../home/programs/git/signing.nix
    ../../home/programs/lazygit
    ../../home/programs/tailscale
    ../../home/programs/wofi

    # Scripts
    ../../home/scripts # All scripts

    # System (Desktop environment like stuff)
    ../../home/programs/waybar
    ../../home/system/hyprland
    ../../home/system/hyprlock
    ../../home/system/hyprpaper
    ../../home/system/zathura
    ../../home/system/mime
    ../../home/system/udiskie
    # ../../home/system/hypridle

  ];

  home = {
    inherit (config.var) username;
    homeDirectory = "/home/" + config.var.username;

    packages = with pkgs; [
      # Apps
      bitwarden # Password manager
      vlc # Video player
      blanket # White-noise app
      obsidian # Note taking app
      planify # Todolists
      gnome-clocks # Clocks app
      mpv # Video player
      brave # Web browser
      nwg-displays # Display management


      # Dev
      go
      bun
      nodejs
      python3
      neovim
      jq
      just
      air
      duckdb
      opencode
      github-cli

      # Utils
      zip
      unzip
      fastfetch
      pamixer
      brightnessctl
      playerctl
      networkmanager
      wofi


      # Social
      telegram-desktop



      # Backup
      vscode
    ];

    file.".config/nvim" = {
      source = ../../home/.config/nvim;
      recursive = true;
    };

    # Don't touch this
    stateVersion = "25.05";
  };

  programs.home-manager.enable = true;
}
