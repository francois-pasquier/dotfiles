# Dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/), for macOS (Apple Silicon) and Linux (Debian/Ubuntu, Fedora, Arch).

## Bootstrap

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply git@github.com:francois-pasquier/dotfiles.git
```

The first `chezmoi apply` configures the system, installs Nix, then installs every package below. It asks for `sudo` a few times.

## What installs what

| Layer | Tool | Source of truth |
| --- | --- | --- |
| CLI tools | Nix with home-manager | `home.nix`, pinned in `flake.nix` |
| macOS apps | Homebrew casks and the Mac App Store (`mas`) | `.chezmoidata/packages.yaml` |
| Linux system packages | `apt`, `dnf` or `pacman` | `.chezmoidata/packages.yaml` |
| Language runtimes (Node, Ruby, pnpm) | mise | `dot_config/mise/config.toml` |
| Shell | zsh with [zsh4humans](https://github.com/romkatv/zsh4humans) and powerlevel10k | `dot_config/zsh/`, `private_dot_p10k.zsh` |

Spotify is installed by hand from spotify.com: the Homebrew cask caused issues, so it stays out of `packages.yaml`.

Configured apps: Ghostty, Zed, tmux, git (with delta), Rift (tiling window manager, macOS), Finicky, ripgrep, VS Code Insiders, and Konsole and kitty on Linux.

## Scripts

chezmoi runs the `run_*` scripts at the repository root:

- `run_once_before_*`: system defaults (Dock, Finder, trackpad on macOS), Nix, and third-party package repositories on Linux.
- `run_onchange_*`: package installation. These run again whenever `packages.yaml`, `home.nix` or `flake.nix` changes.
- `run_once_after_*`: app settings, default shell, fonts, themes, and mise global tools.

## Updating

- `nix-update` bumps the Nix pins, switches home-manager, and prints a package diff.
- `nix-reinstall` switches home-manager without changing the pins.
- `brew upgrade` upgrades Homebrew packages. `chezmoi apply` installs missing ones and leaves installed ones alone.

### Supply-chain cooldown

`nix-update` pins `nixpkgs` and `home-manager` to the newest commits that are at least 7 days old, so a compromised upstream release has a week to be caught before it lands here.

The cooldown does not cover:

- `nixpkgs-fresh`, which floats on purpose for packages that release too often for a week-old pin (currently `claude-code`).
- Homebrew. Taps and casks cannot be pinned to an older commit, and three casks or formulae come from third-party taps (`rift`, `simplemapper`, `snapzy`).
- Installers fetched with `curl` on first setup: Homebrew, Nix, zsh4humans, and Zed on Linux.

## Repository-only files

`LICENSE`, `README.md`, `etc/`, `flake.nix`, `flake.lock`, `home.nix` and `user.nix` are listed in `.chezmoiignore` and never copied to the home directory. `etc/` holds Arch Linux system configuration kept for reference.

## License

[MIT](LICENSE)
