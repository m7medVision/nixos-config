# Security configuration for NixOS
{
  config,
  lib,
  pkgs,
  ...
}:
let
  username = config.var.username;
in
{
  # Enable sudo with password for security
  security.sudo = {
    enable = true;
    wheelNeedsPassword = lib.mkDefault true; # Require password for wheel group
    extraRules = [
      {
        users = [ username ];
        commands = [
          {
            command = "/run/current-system/sw/bin/nixos-rebuild";
            options = [ "NOPASSWD" ];
          }
        ];
      }
    ];
  };

  # Firewall configuration
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ ];
    allowedUDPPorts = [ ];
    # Allow tailscale if needed
    trustedInterfaces = [ "tailscale0" ];
  };

  # Security hardening
  security = {
    # Protect against memory-based attacks
    protectKernelImage = true;

    # Enable AppArmor
    apparmor.enable = lib.mkDefault false;

    # Polkit for authentication
    polkit.enable = true;

    # TPM support
    tpm2.enable = lib.mkDefault false;
  };

  # System audit can be enabled with auditd package if needed

  # Auto-login (disabled for security)
  services.getty.autologinUser = lib.mkDefault null;
}
