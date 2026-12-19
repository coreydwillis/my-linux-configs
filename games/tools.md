# Gaming Tools on Linux

Recommended launchers, utilities, and upscaling tools for gaming on Bazzite and Arch-based distros.

## Bazzite Linux

Bazzite ships with Steam, GPU drivers, Proton/Wine dependencies, and gaming optimizations pre-installed.

* **Steam:** Pre-installed.
* **Lutris:** Pre-installed (or install from **Bazaar**).
* **Heroic Games Launcher** (Epic, GOG, Amazon Games): Install as a Flatpak from **Bazaar** or run:
  ```bash
  flatpak install flathub com.heroicgameslauncher.hgl
  ```
* **[Nebula](https://coreydwillis.github.io/nebula-gog/)** (GOG library, cloud saves, achievements, and Steam shortcuts): Download the `.flatpak` from [Releases](https://github.com/coreydwillis/nebula-gog/releases/latest) and double-click it to install.
* **ProtonUp-Qt** (manage GE-Proton versions): Pre-installed on Bazzite or install via Bazaar (`net.davidotek.pupgui2`).

## Arch / CachyOS

Install the gaming meta-package (includes Steam and core 32-bit/Wine/Vulkan dependencies):

```bash
sudo pacman -S cachyos-gaming-meta
```

### Launchers

* **Steam** (already included if you installed `cachyos-gaming-meta`):
  ```bash
  sudo pacman -Syu steam
  ```
* **Heroic Games Launcher:**
  ```bash
  sudo pacman -S heroic-games-launcher-bin
  ```
* **Lutris:**
  ```bash
  sudo pacman -S lutris
  ```

## Upscaling

### Optitux (OptiScaler GUI)

GUI for selecting games and installing OptiScaler:

```bash
flatpak install ./optitux-gui.flatpak
```
