# NixOS Config

My multi-host NixOS configuration using Hyprland and Home manager.

---

<img src="assets/readme/1-Gruvbox.png" width="75%" />
<img src="assets/readme/2-Gruvbox.png" width="75%" />
<img src="assets/readme/Oxocarbon.png" width="75%" />

---

## Hosts

### Behemoth - Desktop
Primary desktop with multi-monitor setup. 

### Beelzebub - Laptop

### Hyperion - Server
Currently just hosts dockerized game servers. File system is mounted onto Behemoth.

### Oryx - Macbook 
Managed with Nix-Darwin.

### Keats - AI box
Not managed by this repo. DGX Spark serving AI models.

---

## File Structure

```
.
├── AGENTS.md
├── flake.nix
├── flake.lock
├── .sops.yaml
├── statix.toml
│
├── hosts/
│   ├── beelzebub/
│   │   ├── configuration.nix    # System config for the laptop
│   │   ├── drives.nix
│   │   ├── home.nix
│   │   └── hardware-configuration.nix
│   ├── behemoth/
│   │   ├── configuration.nix    # System config for the desktop
│   │   ├── drives.nix
│   │   ├── home.nix
│   │   ├── hardware-configuration.nix
│   │   └── secrets.yaml
│   ├── hyperion/
│   │   ├── configuration.nix    # System config for the server
│   │   ├── home.nix
│   │   ├── hardware-configuration.nix
│   │   └── secrets.yaml
│   └── oryx/
│       ├── configuration.nix    # System config for the Macbook
│       └── home.nix
│
├── modules/
│   ├── darwin/                  # macOS (oryx) modules
│   │   ├── default.nix
│   │   ├── homebrew.nix
│   │   ├── mac-settings.nix
│   │   └── nix-settings.nix
│   │
│   ├── system/                  # NixOS system-level modules
│   │   ├── default.nix
│   │   ├── nix-settings.nix
│   │   ├── fonts.nix
│   │   ├── users.nix
│   │   ├── secrets.nix
│   │   ├── boot/
│   │   │   ├── default.nix
│   │   │   ├── bootloader.nix
│   │   │   └── plymouth.nix
│   │   ├── hardware/
│   │   │   ├── default.nix
│   │   │   ├── bluetooth.nix
│   │   │   └── graphics.nix
│   │   ├── networking/
│   │   │   ├── default.nix
│   │   │   ├── networking.nix   # systemd-networkd + iwd
│   │   │   └── vpn.nix          # Mullvad VPN
│   │   ├── services/
│   │   │   ├── default.nix
│   │   │   ├── audio.nix
│   │   │   ├── docker.nix
│   │   │   ├── tailscale.nix
│   │   │   ├── steam.nix
│   │   │   ├── hyprlock.nix     # PAM service for Hyprlock
│   │   │   ├── display-manager.nix
│   │   │   ├── portals.nix
│   │   │   ├── flatpak.nix      # Flatpak apps via nix-flatpak
│   │   │   └── ai/
│   │   │       ├── default.nix
│   │   │       └── model-schema.nix  # myModules.ai.remote options
│   │   └── servers/
│   │       ├── default.nix
│   │       └── games/
│   │           ├── default.nix
│   │           ├── minecraft.nix
│   │           ├── valheim.nix
│   │           └── palworld.nix
│   │
│   └── home/                    # Home Manager modules
│       ├── default.nix
│       ├── apps/                # Individually configured apps
│       │   ├── default.nix
│       │   ├── alacritty.nix
│       │   ├── btop.nix
│       │   ├── discord.nix
│       │   ├── evince.nix
│       │   ├── imv.nix
│       │   ├── keepassxc.nix
│       │   ├── nautilus.nix
│       │   ├── onlyoffice.nix
│       │   └── games/
│       │       ├── default.nix
│       │       └── prismlauncher.nix
│       ├── config/              # Core user settings
│       │   ├── default.nix
│       │   ├── settings.nix     # Bundle options (applications, desktop, services, gaming)
│       │   ├── xdg.nix          # User dirs + desktop entry overrides
│       │   └── zsh.nix
│       ├── defaults/            # Unconfigured packages
│       │   ├── default.nix
│       │   ├── default-apps.nix
│       │   └── default-utils.nix
│       ├── desktop/             # Desktop environment
│       │   ├── default.nix
│       │   ├── hyprland/        # Hyprland config split across bindings, monitors,
│       │   │                    #   windowrules, look & feel, workspaces, etc.
│       │   ├── quickshell/      # Quickshell bar + panels (assets/, components/,
│       │   │                    #   modules/, services/, shell.qml, quickshell.nix)
│       │   ├── walker/          # Walker launcher config + menus
│       │   └── aerospace/       # macOS window manager config (oryx)
│       ├── dev/
│       │   ├── default.nix
│       │   ├── direnv.nix
│       │   ├── neovim/          # LazyVim config (neovim.nix, config/, plugins/)
│       │   ├── opencode/        # OpenCode AI coding agent
│       │   └── tmux.nix
│       ├── scripts/
│       │   ├── default.nix
│       │   └── screenshot.nix   # grim + slurp + satty
│       ├── services/
│       │   ├── default.nix
│       │   ├── portals.nix
│       │   ├── dropbox.nix
│       │   ├── wallpaper.nix
│       │   ├── hyprlock.nix
│       │   ├── hypridle.nix
│       │   ├── screenshare.nix
│       │   └── swayosd/
│       │       ├── swayosd.nix
│       │       └── style.css
│       └── themes/              # Theme system
│           ├── default.nix      # Imports schema, theme-switcher, and all targets
│           ├── darwin.nix       # macOS theme hooks
│           ├── schema.nix       # Theme option schema + default definitions
│           ├── theme-switcher.nix
│           ├── definitions/     # Nord, Gruvbox, Everforest, Oxocarbon, Nocturne
│           └── targets/         # Per-app colour file generators
│
└── assets/
    ├── icons/                   # SVG/JPG icons used in desktop configs
    ├── readme/                  # README screenshots
    └── wallpapers/              # Per-theme wallpapers
```

---

## Module Design

I've tried to have most features driven by `myModules.*` options rather than direct NixOS settings. Modules are opt-in via `lib.mkEnableOption` and composed at the host level, keeping `hosts/*/configuration.nix` and `hosts/*/home.nix` as thin declaration files and allowing me to easily toggle things on/off. Home bundles (`applications`, `desktop`, `services`, `gaming`) in `modules/home/config/settings.nix` enable groups of sub-modules via `lib.mkDefault true`.

The **theme system** (`modules/home/themes/`) defines a structured `themeType` and generates per-app colour files at build time. Each target module writes CSS variables or config snippets into `~/.config/themes/<name>/`, and the `nix-theme-set` script symlinks the active one to `~/.local/state/theme/current/`. This means live theme changes don't require a rebuild. Themes can then be swapped between by either running `nix-theme-set <name>` or via Quickshell IPC: `qs -c nixshell ipc call panel toggle themes` (Super + Shift + CTRL + Space) and `qs -c nixshell ipc call panel toggle wallpapers` (Super + CTRL + Space). Each theme has it's own wallpapers in `assets/wallpapers/<theme>` and these can also be swapped between using the wallpaper picker.

---

## Flake Inputs

| Input | Purpose |
|---|---|
| `nixpkgs` | NixOS unstable |
| `home-manager` | User environment management |
| `nix-flatpak` | Flatpak app declarations |
| `quickshell` | Quickshell desktop panel/bar |
| `walker` | Application launcher |
| `silentSDDM` | Minimal SDDM theme |
| `sops-nix` | Secrets decryption at activation time |
| `lazyvim` | LazyVim Neovim distribution |
| `flake-compat` | Used to fetch hyprland-preview-share-picker |
| `nix-darwin` | macOS host management (oryx) |
| `nix-homebrew` | Homebrew integration (oryx) |
