# AGENTS.md

## Project
Multi-host Nix flake (NixOS x86_64 + nix-darwin aarch64) using a custom `myModules.*` opt-in option architecture, sops-nix age secrets, a live theme system, and Hyprland/Quickshell desktop. Host files are thin declarations that compose modules.

## Commands (verified)
```bash
# Fast config sanity check (evaluates only, no build) — ~1s
nix eval .#darwinConfigurations.oryx.config.system.stateVersion --json
# works for Linux hosts too from oryx (eval-only):
# nix eval .#nixosConfigurations.behemoth.config.system.stateVersion --json

# Rebuild this Mac (oryx)
darwin-rebuild switch --flake .#oryx

# Rebuild a Linux host — run ON that machine, not from oryx
sudo nixos-rebuild switch --flake .#behemoth
```

Known: `nix flake check` fails on beelzebub with an unresolved cause (not the lazyvim module — `lazyvim.homeManagerModules.default` is wired in behemoth, beelzebub, and oryx `sharedModules`; hyperion has none).

## Boundaries
- Never hand-edit `hosts/*/hardware-configuration.nix` — auto-generated and ignored via `statix.toml`.
- `hosts/behemoth/secrets.yaml` and `hosts/hyperion/secrets.yaml` are sops-age encrypted. Only edit via `sops hosts/<host>/secrets.yaml`; never commit decrypted content. Don't add a secrets.yaml elsewhere without a matching `creation_rules` entry in `.sops.yaml`. sops-nix is actively configured only on hyperion (`myModules.secrets.enable = true` plus declared secrets); behemoth sets `sops.defaultSopsFile` but declares no secrets, so its sops config and `secrets.yaml` are inert.
- Don't run `nixos-rebuild` for Linux hosts from this Mac — deploy on the target machine.
- `flake.lock` is committed.

## Conventions & gotchas
- Most features are opt-in `myModules.*` options (`lib.mkEnableOption`). Host configs stay thin. Bundles (`applications`, `desktop`, `services`, `gaming`) in `modules/home/config/settings.nix` wire sub-modules with `lib.mkDefault true`; the gaming bundle wires `prismlauncher`. Exceptions that apply unconditionally when imported: `modules/system/nix-settings.nix`, `modules/system/users.nix`, `modules/system/services/portals.nix`, and `modules/system/services/flatpak.nix`.
- Beelzebub (laptop) is currently parked — not actively maintained. Expect it to lag behind the other hosts.
- Darwin (oryx) uses `modules/darwin/`, not `modules/system/`. Shared home modules are Linux/Hyprland-oriented; only a subset (zsh, btop, alacritty, neovim, tmux, aerospace, wallpaper, themes/darwin) is Darwin-safe — don't assume. Oryx's WM is Aerospace (`modules/home/desktop/aerospace/`), not Hyprland.
- Linux hosts use Quickshell for the desktop bar/panels (`modules/home/desktop/quickshell/`, launched with `qs -c nixshell`; behemoth and beelzebub set `myModules.quickshell.enable = true`). Edit the Quickshell module for desktop changes; EWW is legacy and unused.
- Theme system: palette definitions in `modules/home/themes/definitions/`, per-app colour generators in `targets/`, option schema in `schema.nix`. Adding a theme = a definition + `assets/wallpapers/<name>/` images, plus adding it to `myModules.themes.definitions`. `schema.nix` defaults to nord, gruvbox, everforest, nocturne, oxocarbon; behemoth and beelzebub use that default, while oryx overrides it to nord + gruvbox in `hosts/oryx/home.nix`. Runtime switching via `nix-theme-set <name>` or Quickshell IPC: `qs -c nixshell ipc call panel toggle themes` (Super+Shift+Ctrl+Space) and `qs -c nixshell ipc call panel toggle wallpapers` (Super+Ctrl+Space) — no rebuild. Walker (Super+Space) is the application launcher, not the theme/wallpaper menu.
- behemoth's Flatpak apps come from the `nix-flatpak` input via `modules/system/services/flatpak.nix`.
- `hyprland-preview-share-picker` is not a flake input; it's fetched via `flake-compat` + `fetchGit` with a pinned rev inside `flake.nix`.
- Linux hosts configure Home Manager with `backupFileExtension = "backup"`, `useGlobalPkgs`/`useUserPackages`, and `extraSpecialArgs = { inherit inputs; ... }` (behemoth/beelzebub also pass `hyprland-preview-share-picker`). Oryx's Darwin Home Manager block uses `useGlobalPkgs`/`useUserPackages` and `extraSpecialArgs = { inherit inputs; }` but omits `backupFileExtension` (known exception).

## Definition of done
- `nix eval .#darwinConfigurations.oryx.config.system.stateVersion --json` succeeds from repo root.
- Deploy verified on the affected host (darwin-rebuild on oryx; nixos-rebuild on the Linux target) or explicitly deferred.
- Secret changes round-trip through `sops` (encrypt/decrypt verified).
- `git status` shows only intended changes.
