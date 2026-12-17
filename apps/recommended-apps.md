# Recommended Apps for Bazzite and Linux

A practical software list for gaming, video editing, photography, writing, and development on **Bazzite Linux** and other Linux desktops.

## How to Install Software on Bazzite (Order of Preference)

1. **Bazaar (Flatpak / Flathub):** Use this first. Apps install in one click, stay isolated from the base OS, and update cleanly alongside Bazzite.
2. **Gear Lever (AppImage):** Best when an app ships an official `.AppImage` without a Flatpak.
3. **Homebrew (`brew`):** Pre-installed on Bazzite for command-line tools (`gh`, `node`, `exiftool`, `imagemagick`) without touching the base OS image.
4. **Distrobox / `ujust`:** Use for heavyweight Linux apps that expect mutable distro directories (like DaVinci Resolve Studio in `davincibox`).
5. **`rpm-ostree` layering:** Keep as a last resort for tools that require deep host integration (such as 1Password browser/SSH integration).

## Video, Audio, and Photography

| App | What It Does | Recommended Install | Flatpak ID / Source |
| :--- | :--- | :--- | :--- |
| **DaVinci Resolve Studio** | Professional video editing & color | `ujust` + Distrobox | [Install Guide](../video-editing/davinci-resolve-install.md) + [AAC Setup](../video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.md) |
| **Bitwig Studio** | Professional DAW / music production | Bazaar (Flathub) | `com.bitwig.BitwigStudio` |
| **darktable** | RAW photo processing (Lightroom alternative) | Bazaar (Flathub) | `org.darktable.Darktable` |
| **digiKam** | Photo library management and tagging | Bazaar (Flathub) | `org.kde.digikam` |
| **GIMP** | Raster image editing | Bazaar (Flathub) | `org.gimp.GIMP` |
| **OpenToonz** | 2D animation software | Bazaar (Flathub) | `io.github.OpenToonz` |
| **AmoK Exif Sorter** | Rename photos/videos by capture date | AppImage + Gear Lever | [Bazzite Setup Guide](../exif-data/amok_exif_sorter_setup_guide_for_bazzite_linux.md) |
| **MakeMKV** | Rip Blu-ray and DVD discs to MKV | Bazaar (Flathub) | `com.makemkv.MakeMKV` |
| **FormatLab** | GUI media format converter | Bazaar (Flathub) | `com.warlordsoftwares.formatlab` |
| **alsa-scarlett-gui** | Focusrite Scarlett / Clarett mixer GUI | GitHub Flatpak | [Setup Notes Below](#focusrite-scarlett-alsa-scarlett-gui) |
| **Gradia** / **Flameshot** | Annotated screenshots | Bazaar (Flathub) | `be.alexandervanhee.gradia` / `org.flameshot.Flameshot` |
| **VLC** / **Haruna** | Video playback | Bazaar (Flathub) | `org.videolan.VLC` / `org.kde.haruna` |
| **Jellyfin Desktop** | Self-hosted media library client | Bazaar (Flathub) | `org.jellyfin.JellyfinDesktop` |

## Gaming, Emulation, and Hardware

| App | What It Does | Recommended Install | Flatpak ID / Source |
| :--- | :--- | :--- | :--- |
| **Steam** | PC game library and Proton | Pre-installed on Bazzite | Built-in |
| **Heroic Games Launcher** | Epic, GOG, and Amazon Games | Bazaar (Flathub) | `com.heroicgameslauncher.hgl` |
| **ProtonPlus** | Install and manage GE-Proton / Wine runners | Bazaar (Flathub) | `com.vysp3r.ProtonPlus` |
| **Protontricks** | Winetricks helper for Steam Proton prefixes | Bazaar (Flathub) | `com.github.Matoking.protontricks` |
| **Bottles** | Run Windows apps and non-Steam games | Bazaar (Flathub) | `com.usebottles.bottles` |
| **LACT** | GPU fan curves, power limits, overclocking | Bazaar + `lactd` daemon | `io.github.ilya_zlobintsev.LACT` ([Notes](#lact-gpu-control)) |
| **OpenDeck** | Elgato Stream Deck controller for Linux | Bazaar + udev rule | `me.amankhanna.opendeck` ([Notes](#opendeck-elgato-stream-deck)) |
| **RetroArch** | Multi-system emulation frontend | Bazaar (Flathub) | `org.libretro.RetroArch` |
| **OpenMW** | Open-source Morrowind engine | Bazaar (Flathub) | `org.openmw.OpenMW` |
| **Minecraft Bedrock Launcher** | Run Minecraft Bedrock Edition on Linux | Bazaar (Flathub) | `io.mrarm.mcpelauncher` |
| **DCoTE Launcher & Mod Studio** | Native Linux Dark Corners of the Earth + modding | GitHub Flatpak | [Dark Corners on Linux](../games/dark-corners-of-the-earth.md) |

## Productivity, Writing, and Reading

| App | What It Does | Recommended Install | Flatpak ID / Source |
| :--- | :--- | :--- | :--- |
| **Obsidian** | Local-first Markdown notes and wiki | Bazaar (Flathub) | `md.obsidian.Obsidian` |
| **LibreOffice** | Documents, spreadsheets, presentations | Bazaar (Flathub) | `org.libreoffice.LibreOffice` |
| **Dropbox** | Cloud file sync | Bazaar (Flathub) | `com.dropbox.Client` |
| **1Password** | Password manager & SSH agent | `rpm-ostree` (exception) | [Setup Notes Below](#1password) |
| **bibisco** | Novel planning and long-form writing | Distrobox or `.rpm` | [Setup Notes Below](#bibisco-and-krusader) |
| **Cozy** | Audiobook player | Bazaar (Flathub) | `com.github.geigi.cozy` |
| **Foliate** | eBook reader (EPUB, MOBI, Kindle) | Bazaar (Flathub) | `com.github.johnfactotum.Foliate` |
| **OpenComic** | Comic and manga reader (CBZ, CBR, PDF) | Bazaar (Flathub) | `app.opencomic.OpenComic` |
| **Okular** | PDF viewer and annotator | Bazaar (Flathub) | `org.kde.okular` |

## Browsers and Communication

| App | What It Does | Recommended Install | Flatpak ID / Source |
| :--- | :--- | :--- | :--- |
| **Zen Browser** | Privacy-focused Firefox-based browser | Bazaar (Flathub) | `app.zen_browser.zen` |
| **Firefox** / **Google Chrome** | Standard web browsers | Bazaar (Flathub) | `org.mozilla.firefox` / `com.google.Chrome` |
| **Discord** | Voice, chat, and gaming communities | Bazaar (Flathub) | `com.discordapp.Discord` |
| **Signal Desktop** | Encrypted messaging | Bazaar (Flathub) | `org.signal.Signal` |
| **Caprine** | Desktop Facebook Messenger client | Bazaar (Flathub) | `com.sindresorhus.Caprine` |

## Development, Containers, and System Utilities

| App | What It Does | Recommended Install | Flatpak ID / Source |
| :--- | :--- | :--- | :--- |
| **Visual Studio Code** | Code editor | Bazaar (Flathub) | `com.visualstudio.code` |
| **Cursor** | AI code editor | AppImage + Gear Lever | [Setup Notes Below](#cursor) |
| **GitHub Desktop** | Git GUI client | Bazaar (Flathub) | `io.github.shiftey.Desktop` |
| **Gear Lever** | Manage AppImages and desktop entries | Bazaar (Flathub) | `it.mijorus.gearlever` |
| **Flatseal** | Manage Flatpak sandbox permissions | Bazaar (Flathub) | `com.github.tchx84.Flatseal` |
| **DistroShelf** / **BoxBuddy** | GUI managers for Distrobox containers | Bazaar (Flathub) | `com.ranfdev.DistroShelf` / `io.github.dvlv.boxbuddyrs` |
| **Mission Center** | Task Manager-style CPU/GPU/RAM monitor | Bazaar (Flathub) | `io.missioncenter.MissionCenter` |
| **Filelight** | Visual disk space analyzer | Bazaar (Flathub) | `org.kde.filelight` |
| **Volume Control** (`pavucontrol`) | Per-app PipeWire/PulseAudio mixer | Bazaar (Flathub) | `org.pulseaudio.pavucontrol` *(avoid layering RPM)* |
| **Virtual Machine Manager** | KVM / QEMU virtual machines | Bazaar (Flathub) | `org.virt_manager.virt-manager` |
| **qBittorrent** | BitTorrent client | Bazaar (Flathub) | `org.qbittorrent.qBittorrent` |
| **Speedtest** | Internet speed test utility | Bazaar (Flathub) | `xyz.ketok.Speedtest` |
| **Krusader** | Twin-panel file manager | `rpm-ostree` or Distrobox | [Setup Notes Below](#bibisco-and-krusader) |
| **`gh`, `node`, `exiftool`** | CLI tools (GitHub, Node.js, EXIF) | Homebrew (`brew`) | `brew install gh node exiftool` |

## Setup Notes for Non-Flatpak and Hardware-Access Apps

### Quick Batch Install (Flathub CLI)

If you prefer installing Flatpaks from the terminal instead of clicking in Bazaar, pass any of the Flathub IDs above to `flatpak install`:

```bash
flatpak install flathub \
  it.mijorus.gearlever \
  com.github.tchx84.Flatseal \
  io.missioncenter.MissionCenter \
  com.heroicgameslauncher.hgl \
  com.vysp3r.ProtonPlus \
  md.obsidian.Obsidian
```

### 1Password

1Password is one of the rare exceptions where `rpm-ostree` layering makes sense on Bazzite. Running 1Password inside a Flatpak or Distrobox sandbox breaks native browser extension autofill, system unlock, and the host SSH agent.

1. Download the official `.rpm` from [1password.com/downloads/linux](https://1password.com/downloads/linux/).
2. Layer it onto Bazzite and reboot:
   ```bash
   sudo rpm-ostree install ./1password-latest.rpm
   systemctl reboot
   ```

### LACT (GPU Control)

1. Install **LACT** from **Bazaar** (`flatpak install flathub io.github.ilya_zlobintsev.LACT`).
2. Launch LACT. Because changing GPU clocks and fan curves requires root privileges, LACT will prompt to install its background `lactd` systemd daemon.
3. Accept the prompt, authenticate, and reboot. Verify the daemon anytime with `systemctl status lactd`.

### OpenDeck (Elgato Stream Deck)

1. Install **OpenDeck** from **Bazaar** (`flatpak install flathub me.amankhanna.opendeck`).
2. Add a persistent udev rule on the Bazzite host so the Flatpak can access Elgato USB hardware:
   ```bash
   sudo tee /etc/udev/rules.d/40-streamdeck.rules <<'EOF'
   SUBSYSTEM=="usb", ATTRS{idVendor}=="0fd9", TAG+="uaccess"
   SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0fd9", TAG+="uaccess"
   EOF
   sudo udevadm control --reload-rules
   sudo udevadm trigger
   ```
3. Unplug and replug your Stream Deck, then launch OpenDeck.

### Focusrite Scarlett (`alsa-scarlett-gui`)

Bazzite ships with a modern Linux kernel (6.7+) that includes the built-in `scarlett2` USB mixer driver.

* Download the `.flatpak` bundle from [geoffreybennett/alsa-scarlett-gui Releases](https://github.com/geoffreybennett/alsa-scarlett-gui/releases) and install it with:
  ```bash
  flatpak install --user ./alsa-scarlett-gui-*.flatpak
  ```
* If no prebuilt `.flatpak` is attached for the latest release, clone the repository and build locally with `flatpak-builder --user --install --force-clean flatpak-build vu.b4.alsa-scarlett-gui.yml`.
* **Note:** Routing and mixer controls work inside the Flatpak, but 4th Gen Scarlett firmware updates require native host or Fedora Toolbox USB access rather than the Flatpak sandbox.

### Cursor

Cursor is not on Flathub, so use **Gear Lever** with the official AppImage:

1. Download the Linux x86-64 `.AppImage` from [cursor.com](https://www.cursor.com/).
2. Drag and drop the `.AppImage` into **Gear Lever** and click **Move to the app menu**.
3. If Cursor fails to launch due to Electron sandbox restrictions on immutable desktops, add `--no-sandbox` to its launch arguments in Gear Lever.

### bibisco and Krusader

Neither **bibisco** nor **Krusader** is currently published on Flathub:

* **bibisco:** Download the Linux `.rpm` from [bibisco.com](https://bibisco.com/) and install it inside a Fedora Distrobox (recommended, then export with `distrobox-export --app bibisco`), or layer it locally with `sudo rpm-ostree install ./bibisco-*.rpm`.
* **Krusader:** On KDE Bazzite, try **Dolphin's built-in Split View (`F3`)** first to avoid layering. If you specifically want Krusader, install it in a Fedora Distrobox or layer it with `sudo rpm-ostree install krusader`.

### CLI Tools via Homebrew (`brew`)

Avoid layering CLI developer tools like `nodejs` via `rpm-ostree` on Bazzite. Use the pre-installed Homebrew instead:

```bash
brew install gh node exiftool imagemagick
```
