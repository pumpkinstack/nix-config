# NixOS configuration

My flake-based NixOS setup, using Home Manager and Hyprland.

## Layout

| Path | Contents |
| --- | --- |
| `flake.nix` | Inputs and system definition |
| `home/` | User config: browser (Zen), Hyprland, Nixcord, packages, XDG defaults |
| `modules/system/` | System config: boot, desktop, gaming, services |
| `overlays/` | Custom packages: `colorice`, `photocraft`, `heroic-beta` |
| `shell/` | Development shells |

## Usage

Replace `<host>` with the configuration name in `flake.nix`.

```sh
sudo nixos-rebuild switch --flake .#<host>   # apply
nix flake update                             # update inputs
```

This config is specific to my hardware. Review `modules/system/boot.nix` before reusing it, as it blacklists the `uvcvideo` (webcam) and `mt7921e` (MediaTek Wi-Fi) drivers.

## Keybinds

| Keys | Action |
| --- | --- |
| `Mod + B` | Browser |
| `Mod + E` | File manager |
| `Mod + Shift + V` | Code editor |
| `Mod + H` | Heroic (beta) |
| `Mod + Shift + W` | Set wallpaper |
| `Print` | Screenshot monitor |
| `Mod + Print` | Screenshot window |
| `Mod + Shift + Print` | Screenshot region to clipboard |
| `Mod + Alt + Print` | Screenshot region, frozen screen |

The full list is in `home/hyprland/modules/binds.lua`.# nixos-config

My personal NixOS configuration using flakes and Home Manager.

## System

| | |
|---|---|
| **Host** | leyndell |
| **WM** | Hyprland |
| **Shell** | Nix shell (home-manager) |
| **GPU** | NVIDIA |
| **Display** | Wayland |

## Stack

- **Terminal** — Kitty
- **Editor** — VSCodium + NixVim
- **Browser** — Zen
- **Launcher** — Rofi
- **Notifications** — SwayNC
- **Theming** — Matugen + Wallust (material you / wallpaper-based colors)
- **Wallpaper** — mpvpaper + wallpaper changer script
- **Logout** — wlogout

## Structure

```
.
├── flake.nix          # Entrypoint
├── home/              # Home Manager modules
│   ├── hyprland/      # Hyprland config (binds, animations, rules, etc.)
│   ├── quickshell/    # Bar and widgets (QML)
│   ├── matugen/       # Color templates for all apps
│   ├── wallust/       # Wallpaper-based color templates
│   └── ...
├── hosts/
│   └── leyndell/      # Host-specific config + hardware
└── modules/
    └── system/        # System-level NixOS modules
        └── nixvim/    # Neovim config via nixvim
```

## Note

> This config is tailored to my specific hardware and setup. Don't blindly apply it —
> at minimum you'll need to replace `hosts/leyndell/hardware-configuration.nix` with
> your own (generated via `nixos-generate-config`).
