System vs User Ownership

This document explains the intended rules for where configuration should live in this repo.

- System (nixos/*): system services, system-wide packages required at boot, hardware configuration, firewall, users' system settings that affect login or init. Examples: `networking`, `services.*` for daemons, `environment.systemPackages`.

- User (home/* and hosts/*/home.nix): per-user dotfiles, GUI tray apps, per-user packages that are not required at boot, window manager config, user-specific scripts and X/Wayland helpers. Examples: `home.packages`, GUI systrays, `~/.config` sources.

Guidelines

- Prefer enabling daemons (tailscaled, NetworkManager) at system level.
- Keep GUI helpers (systrays) and session-only tools in `home.packages`.
- Avoid duplicate package entries; if both system and user need a package, prefer system unless the package must be in user profile.
- If Home Manager provides program config (e.g. zsh), set `ignoreShellProgramCheck = true` in NixOS users to avoid login checks.

If you're unsure where to place something, open an issue or ask in the README thread for clarification.
