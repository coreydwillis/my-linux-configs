# Installing DaVinci Resolve on Linux

Choose the section that matches your distribution.

## Bazzite Linux (Recommended: `davincibox`)

Bazzite includes a built-in `ujust` recipe that sets up **davincibox** (a pre-configured Distrobox container with GPU acceleration and required libraries).

1. Download the Linux installer `.zip` from [Blackmagic Design](https://www.blackmagicdesign.com/products/davinciresolve).
2. Run the built-in Bazzite installer from your host terminal:
   ```bash
   ujust install-resolve
   ```
3. Once DaVinci Resolve Studio is running, follow [Enable AAC Playback and Export on Bazzite Linux](davinci_resolve_studio_aac_support_on_bazzite_linux.md) to add native AAC audio import and MP4 AAC export without transcoding.

## Arch Linux (AUR)

Check the [Arch Wiki DaVinci Resolve page](https://wiki.archlinux.org/title/DaVinci_Resolve) for current GPU driver requirements.

1. Download the Linux installer `.zip` from [Blackmagic Design](https://www.blackmagicdesign.com/products/davinciresolve).
2. Install with `paru` (or `yay`):

   **DaVinci Resolve (Free):**
   ```bash
   paru -S davinci-resolve
   ```

   **DaVinci Resolve Studio:**
   ```bash
   paru -S davinci-resolve-studio
   ```

   *(If the AUR helper prompts for the installer archive, place the downloaded `.zip` in your AUR build cache directory, for example `~/.cache/paru/clone/davinci-resolve-studio/`.)*

## Fedora (Native Host)

1. Install required compatibility libraries before running the Blackmagic installer:
   ```bash
   sudo dnf install libxcrypt-compat libcurl libcurl-devel mesa-libGLU --allowerasing
   ```
2. Extract the Blackmagic installer `.zip` and run the installer script.
3. **Optional library conflict fix:** If Resolve fails to launch on newer Fedora versions due to bundled GLib conflicts, move the conflicting bundled libraries out of `/opt/resolve/libs`:
   ```bash
   cd /opt/resolve/libs
   sudo mkdir -p disabled-libraries
   sudo mv libglib* libgio* libgmodule* disabled-libraries/
   ```

## Next Steps

* **AAC playback and export (Studio):** [Enable AAC Playback and Export on Bazzite Linux](davinci_resolve_studio_aac_support_on_bazzite_linux.md)
* **Additional video export plugins:** [Export Plugins for DaVinci Resolve](davinci-resolve-export.md)
* **Importing media / OBS settings (Free or fallback):** [Import Videos to DaVinci Resolve](davinci-resolve-import.md)
