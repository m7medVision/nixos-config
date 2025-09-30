TODO: NixOS configuration cleanup

This document summarizes findings from a scan of the NixOS configuration in this repository and lists recommended fixes and follow-ups. It focuses on correctness, unused references, and configuration issues that will prevent the system from evaluating or behaving as expected.

Actions already taken
- Removed the `jack` server from `flake.nix` (nixosConfigurations.jack) per your approval.
- Backed up server host files to `hosts/server.bak` (do not delete; it's a full copy of the previous server config).

High priority (should fix before rebuilding)
- Duplicate `services` blocks in `nixos/utils.nix`: the file defines `services = { ... }` twice which means the first definition (xserver, gnome-keyring, psd) will be overwritten by the later one (dbus, gvfs, upower, etc.). Merge these into a single `services` attribute so all entries are applied.
- Missing `home/programs/nvf`: `hosts/server/home.nix` previously imported `../../home/programs/nvf`. That host has been removed and backed up to `hosts/server.bak`, but if you plan to reintroduce the server or use `nvf` elsewhere, either add `home/programs/nvf/default.nix` or remove references.
- Empty `sha256` in `nixos/sddm.nix`: a `fetchurl` call for an animated wallpaper has `sha256 = "";` which will cause evaluation to fail. Replace with the correct hash or remove the fetch.
- `system.stateVersion` mismatch: laptop uses `25.05`, the server previously used `24.05`. With the server removed this is less urgent, but if you add new hosts align the `system.stateVersion` intentionally.
- `home/programs/tailscale/default.nix` references `pkgs` (via `${pkgs.tailscale-systray}`) but the file only receives `inputs`. Ensure `pkgs` is available in the scope or reference `inputs.nixpkgs-stable.legacyPackages.x86_64-linux` consistently when needed.

Medium priority (cleanup / consistency / robustness)
- Unused or unclear flake inputs: `flake.nix` contains many inputs (apple-fonts, nixcord, spicetify-nix, nvf, stylix, hyprland, sops-nix, nixarr, eleakxir, split-monitor-workspaces). I removed the server entry but left the inputs intact — audit and remove inputs that are not used by any remaining modules.
- Multiple `nix.settings`/`nixpkgs.config` customizations spread across `nixos/nix.nix` and `nixos/nvidia.nix`: consolidate them (e.g., `allowUnfree`, substituters, `trusted-public-keys`) into a single place or document why some settings are split.
- Repeated environment variables and Wayland hints in `home/system/hyprland/default.nix`: there are many duplicate env entries (e.g., `QT_AUTO_SCREEN_SCALE_FACTOR`, `ELECTRON_OZONE_PLATFORM_HINT`, `SDL_VIDEODRIVER`). Clean duplicates to reduce confusion.
- `home/` contains `programs/discord/default.nix` which imports `inputs.nixcord`; confirm it's used by any active host or remove it.

Low priority / suggestions
- Consider adding a `README.md` for the Nix configuration describing host differences and how to add/remove modules. Document expected `stateVersion` and host-specific overrides.
- Run a flake evaluation (`nix flake check` / `nixos-rebuild build`) after fixes to catch evaluation-time errors (requires permission to run commands locally — I can run these for you).

Full TODO list (updated)
1) Merge duplicate `services` blocks in `nixos/utils.nix` (HIGH)
   - Ensure `xserver`, `psd`, `gnome.gnome-keyring`, `dbus`, `gvfs`, `upower`, `udisks2`, and related service config are preserved in one combined `services` attribute.
2) Fix `nixos/sddm.nix` fetchurl call (HIGH)
   - Replace the empty `sha256` with the real hash or remove that wallpaper branch.
3) Decide what to do about `nvf` and missing home module (HIGH)
   - Either add `home/programs/nvf/default.nix` or remove references where present (server was removed and backed up to `hosts/server.bak`).
4) Standardize `system.stateVersion` for future hosts (MEDIUM)
   - Choose `25.05` or `24.05` and update host configs accordingly (server was 24.05, laptop 25.05).
5) Audit and prune flake inputs (MEDIUM)
   - Remove unused inputs from `flake.nix` or document why they remain.
6) Clean duplicated env variables/entries in `home/system/hyprland/default.nix` (MEDIUM)
7) Consolidate `nixpkgs.config` / `nix.settings` across modules (MEDIUM)
8) Confirm `home/programs/discord` usage and `inputs.nixcord` (MEDIUM)
9) Add README/documentation for repo config and host differences (LOW)
10) Run `nix flake check` and `nixos-rebuild build` for the laptop host to verify evaluation (LOW; I can run this if you want).

Backups and removal notes
- The `jack` server entry was removed from `flake.nix`.
- The server host directory was moved to `hosts/server.bak` — no files were deleted. If desired I can delete the backup later.

Next steps I can take now (pick any):
- Apply the `nixos/utils.nix` merge and `nixos/sddm.nix` sha fix, then run `nix flake check` for the repo.
- Audit and remove unused flake inputs.
- Create a `home/programs/nvf/default.nix` stub if you want to keep the `nvf` reference for future use.

Tell me which of the next steps I should take and whether you want flake evaluation/`nixos-rebuild` runs (I'll ask for permission before running any destructive or system-level commands).