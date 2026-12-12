# dotfiles

Arch Linux + GNOME configuration dotfiles

## Quick Setup (Remote 1-Time Provisioning)

Run all configuration scripts from GitHub (interactive):
```bash
bash <(curl -sL "https://raw.githubusercontent.com/pedrorochaOSX/dotfiles/refs/heads/main/RunAll.sh")
```

Run non-interactive:
```bash
bash <(curl -sL "https://raw.githubusercontent.com/pedrorochaOSX/dotfiles/refs/heads/main/RunAll.sh") --yes
```

> **How it works**: `RunAll.sh` downloads a single GitHub tarball archive into `/tmp`, extracts configs, lets you interactively choose and run setup scripts that copy configuration files to their proper places (`~/.config/`, `~/.zshrc`, etc.), and cleans up the temporary directory when finished. Zero leftover repository.

## Local Installation

Clone and run locally:
```bash
git clone https://github.com/pedrorochaOSX/dotfiles.git
cd dotfiles
./RunAllLocal.sh
```

Local non-interactive:
```bash
./RunAllLocal.sh --yes
```

## Structure

- **`configs/`**: Separated, syntax-highlighted configuration files:
  - `ghostty/config`: Ghostty terminal configuration
  - `zellij/config.kdl`: Zellij terminal multiplexer configuration
  - `nvim/`: LazyVim configuration (`init.lua`, `lua/config/`, `lua/plugins/`)
  - `zsh/`: Zsh shell configuration (`.zshrc`, `pedrorochaosx.zsh-theme`)
  - `packages.txt`: List of pacman system packages
- **`scripts/`**: Modular setup scripts that copy (`cp`) configurations into place:
  - `InstallPackages.sh`: Install system packages (pacman)
  - `GitHubAuth.sh`: GitHub CLI authentication (`gh auth login`)
  - `ZshConfig.sh`: Configure Zsh, Oh My Zsh, theme, and `.zshrc`
  - `GhosttyConfig.sh`: Install and copy Ghostty configuration
  - `ZellijConfig.sh`: Copy Zellij configuration
  - `NeovimConfig.sh`: Copy LazyVim configuration
  - `GetFonts.sh`: Download and install JetBrainsMono Nerd Font
  - `GnomeExtensions.sh`: Download and install GNOME shell extensions
  - `GnomeConfig.sh`: Apply GNOME desktop settings via `dconf load`
- **`gnome-settings-filtered.ini`**: GNOME dconf settings (see [GNOME Settings](#gnome-settings)).
- **`RunAll.sh`**: Remote & local entrypoint with tarball extraction and cleanup.
- **`RunAllLocal.sh`**: Local entrypoint for running directly from the cloned repository.

## GNOME Settings

`gnome-settings-filtered.ini` is a `dconf dump /` export filtered down to portable desktop settings.
Values come from the latest dump (2026-10-02); only sections/keys also present in the previous
curated backup are kept. Machine-specific state (window sizes, recent folders, notifications,
wallpaper, network profiles, app folders) is intentionally excluded.

Apply manually:
```bash
dconf load / < gnome-settings-filtered.ini
```

### Included sections

| Section | Purpose |
|---|---|
| `org/gnome/desktop/interface` | Theme, accent color, fonts, cursor, clock |
| `org/gnome/desktop/peripherals/*` | Keyboard repeat, mouse/touchpad speed and accel |
| `org/gnome/desktop/wm/*`, `org/gnome/mutter*` | Window keybindings, workspaces, tiling |
| `org/gnome/shell/keybindings` | Shell shortcuts (screenshot, message tray, quick settings) |
| `org/gnome/settings-daemon/plugins/*` | Media keys, night light, power/suspend |
| `org/gnome/nautilus/*` | File manager list view and preferences |
| `org/gnome/shell` | Enabled/disabled extensions, favorite apps, app grid layout |
| `org/gnome/shell/extensions/*` | Extension settings (dash-to-panel, dash-to-dock, just-perfection, ding, tophat, tiling-assistant, clipboard-indicator, resource-monitor) |
| `org/gnome/terminal/*`, `org/gtk/*` | GNOME Terminal profile, GTK file/color chooser |

### Extra sections

These were not in the previous backup but are kept because other keys depend on them:

- **`media-keys/custom-keybindings/custom0`**: custom shortcut `Shift+Super+Z` → `flameshot gui`
  (region screenshot). Referenced by `media-keys/custom-keybindings`.
- **`extensions/clipboard-indicator`**: [Clipboard Indicator](https://extensions.gnome.org/extension/779/clipboard-indicator/)
  (`clipboard-indicator@tudmotu.com`). Clipboard history opened with `Super+V` at cursor,
  5 entries, cleared on boot/interval, hidden from top bar.
- **`extensions/resource-monitor`**: [Resource Monitor](https://extensions.gnome.org/extension/1634/resource-monitor/)
  (`Resource_Monitor@Ory0n`). CPU/RAM/swap/disk/net/CPU temperature in top bar, 1s refresh,
  click opens `btop`.

> [!NOTE]
> `resource-monitor` stores hardware-specific paths (disk UUIDs, `/sys/class/hwmon/hwmon4`
> coretemp sensors). On different hardware those entries won't match and must be reselected
> in the extension preferences.
