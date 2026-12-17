# Installing Game Mods on Linux

Most PC game mods work cleanly on Linux either via manual file drops into the game directory or through a mod manager.

## Manual Install

Dropping mod files directly into the game's install directory (usually inside `~/.local/share/Steam/steamapps/common/<Game>/`) works reliably for simple mods.

## Native Linux Mod Managers

### Limo (Recommended)

General-purpose native Linux mod manager with NexusMods API and LOOT support.

* **Repository:** [limo-app/limo](https://github.com/limo-app/limo)
* **Flatpak (Bazzite / any distro):** [Flathub](https://flathub.org/apps/io.github.limo_app.limo)
  ```bash
  flatpak install flathub io.github.limo_app.limo
  ```
* **Arch Linux (AUR):**
  ```bash
  paru -S limo
  # or development build:
  paru -S limo-git
  ```

### NexusMods App

Official cross-platform replacement for Vortex (actively in development; check supported games before switching):

* **Repository:** [Nexus-Mods/NexusMods.App](https://github.com/Nexus-Mods/NexusMods.App)

## Windows Mod Managers via Wine / Lutris

If a specific game requires a Windows-only mod manager, use the community Lutris installers:

* [Mod Organizer 2 (Lutris)](https://lutris.net/games/mod-organizer-2/)
* [Vortex Mod Manager (Lutris)](https://lutris.net/games/vortex-mod-manager/)
