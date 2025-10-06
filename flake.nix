{
  description = "Nixy - Unified Hyprland Ecosystem Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.05";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";
    stylix.url = "github:danth/stylix";
    apple-fonts.url = "github:Lyndeno/apple-fonts.nix";
    sops-nix.url = "github:Mic92/sops-nix";
    nixarr.url = "github:rasmus-kirk/nixarr";
    eleakxir.url = "github:anotherhadi/eleakxir";
    split-monitor-workspaces = {
      url = "github:Duckonaut/split-monitor-workspaces";
      inputs.hyprland.follows = "hyprland";
    };
    vicinae.url = "github:vicinaehq/vicinae";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-stable,
      home-manager,
      stylix,
      vicinae,
      ...
    }:
    let
      system = "x86_64-linux";
      lib = nixpkgs-stable.lib;

      # Helper function to generate system configurations
      mkSystem =
        hostname: extraModules:
        nixpkgs-stable.lib.nixosSystem {
          inherit system;
          modules = [
            {
              nixpkgs.config.allowUnfree = true;
              _module.args = { inherit inputs; };
            }
            home-manager.nixosModules.home-manager
            stylix.nixosModules.stylix
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit inputs; };
                users.mohammed = import ./hosts/${hostname}/home.nix;
                sharedModules = [ vicinae.homeManagerModules.default ];
              };
            }
            ./hosts/${hostname}/configuration.nix
          ]
          ++ extraModules;
        };

      # Helper function to generate home configurations (standalone)
      mkHome =
        hostname: extraModules:
        home-manager.lib.homeManagerConfiguration {
          pkgs = inputs.nixpkgs-stable.legacyPackages.${system};
          extraSpecialArgs = { inherit inputs system; };
          modules = [
            {
              nixpkgs.config.allowUnfree = true;
              home = {
                username = "mohammed";
                homeDirectory = "/home/mohammed";
                stateVersion = "25.05";
              };
            }
            ./hosts/${hostname}/home.nix
            inputs.vicinae.homeManagerModules.default
          ]
          ++ extraModules;
        };

    in
    {
      # System configurations
      nixosConfigurations = {
        nixos = mkSystem "laptop" [
          ./profiles/system-optimizations
        ];
      };

      # Home Manager configurations
      homeConfigurations = {
        mohammed = mkHome "laptop" [
          ./profiles/home-optimizations
        ];
      };

      # Development utilities
      devShells.${system}.default = nixpkgs.legacyPackages.${system}.mkShell {
        buildInputs = with nixpkgs.legacyPackages.${system}; [
          nil
          nixfmt-rfc-style
          statix
          deadnix
          nh
          nix-inspect

        ];
      };

      # CLI utilities
      apps.${system} = {
        home-manager = {
          type = "app";
          program = "${home-manager.packages.${system}.home-manager}/bin/home-manager";
          meta.description = "Home Manager CLI tool";
        };

        rebuild = {
          type = "app";
          program = toString (
            nixpkgs.legacyPackages.${system}.writeShellScript "rebuild" ''
              echo "Rebuilding NixOS configuration..."
              sudo nixos-rebuild switch --flake .#nixos
            ''
          );
          meta.description = "Rebuild NixOS system";
        };

        hm-switch = {
          type = "app";
          program = toString (
            nixpkgs.legacyPackages.${system}.writeShellScript "hm-switch" ''
              echo "Switching Home Manager configuration..."
              home-manager switch --flake .#mohammed
            ''
          );
          meta.description = "Switch Home Manager configuration";
        };
      };

      # Formatter
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-rfc-style;
    };
}
