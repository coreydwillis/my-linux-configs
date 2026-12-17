# Enabling AAC Playback and Export in DaVinci Resolve Studio on Bazzite Linux

This guide covers how to build and install **`hexitnz/resolve-linux-aac-full`** on Bazzite Linux so **DaVinci Resolve Studio** (verified on **21.2.2**) can both **play AAC audio on the timeline** and **export AAC audio** without converting your media files first.

## Requirements

* **DaVinci Resolve Studio** (third-party `IOPlugins` are disabled in the free Linux version).
* **`davincibox`** Distrobox container with Resolve Studio installed at `/opt/resolve` inside the container.
* **Podman** on the Bazzite host (included with Bazzite by default).

> **Important:** Run `build.py` on the **Bazzite host** so it can use Podman. Only run `cp`, `install.py check`, and `install.py install` inside `davincibox`.

## 1. Clone the Plugin Repository

On the Bazzite host terminal:

```bash
git clone https://github.com/hexitnz/resolve-linux-aac-full.git
cd "$HOME/resolve-linux-aac-full"
```

## 2. Copy the Resolve CodecPlugin SDK From `davincibox`

Copy the SDK out of the container to a temporary cache folder that the Bazzite host can read:

```bash
mkdir -p "$HOME/.cache/resolve-sdk"
distrobox enter davincibox -- cp -r /opt/resolve/Developer/CodecPlugin "$HOME/.cache/resolve-sdk/"
```

## 3. Build the Plugin Package on the Bazzite Host

Run `build.py` directly on the Bazzite host using Podman. It pulls a disposable Rocky Linux 8 container, compiles FDK-AAC statically, builds both the decoder and encoder plugins, runs the built-in tests, and writes the portable release package to `$HOME/aac-plugin-release`:

```bash
python3 build.py \
  --runtime podman \
  --sdk "$HOME/.cache/resolve-sdk/CodecPlugin/Examples/x264_encoder_plugin" \
  --output "$HOME/aac-plugin-release"
```

When finished, you should see:

```text
PASS: Linux ABI <= GLIBC 2.28 / GLIBCXX 3.4.25; no external codec dependency
==> Portable package built and verified
Package: /var/home/<user>/aac-plugin-release
Share: /var/home/<user>/aac-plugin-release.tar.gz
```

*(You may see a harmless `cp: cannot stat '/source/licenses/aac-encoder.txt'` message and `-Wmultichar` compiler warnings during the build; they do not affect the output package.)*

## 4. Check Compatibility Inside `davincibox`

Close DaVinci Resolve Studio completely, move into `$HOME/aac-plugin-release`, and run the compatibility check against your installed Resolve binary:

```bash
cd "$HOME/aac-plugin-release"
distrobox enter davincibox -- python3 install.py check --root /opt/resolve
```

Wait until you see:

```text
Package checksums and Resolve bridge patterns passed. Other Resolve versions still require playback testing.
```

## 5. Install the Plugin Into `davincibox`

From inside `$HOME/aac-plugin-release`, run the installer inside `davincibox`:

```bash
distrobox enter davincibox -- python3 install.py install --root /opt/resolve
```

You should see:

```text
Installed AAC plugin(s). Relaunch Resolve. Its executable, bundled libraries, and media were not changed.
```

*(If you ever get a permission error writing to `/opt/resolve`, run the command with `sudo python3` instead.)*

## 6. Clean Up the Temporary SDK Copy

Once installed, remove the temporary SDK copy from your cache:

```bash
rm -rf "$HOME/.cache/resolve-sdk"
```

## 7. Verify Playback and Export

1. Launch **DaVinci Resolve Studio**.
2. Import an **MP4 file with AAC audio** that has not been imported into that project before (previously imported clips may keep a cached silent waveform).
3. Confirm the audio waveform appears and plays on the timeline.
4. On the **Deliver** page, choose **MP4** and export a short clip using **AAC (FDK-AAC)**, then confirm the exported file plays with audio.

## Updating or Uninstalling

* To uninstall cleanly later, run from `$HOME/aac-plugin-release`:

  ```bash
  distrobox enter davincibox -- python3 install.py uninstall
  ```

* If you upgrade DaVinci Resolve Studio to a newer version, re-run the `check` command before assuming the decoder bridge is still compatible.

## Credits

* **AAC Decoder + Encoder Plugin and In-Memory Bridge:** [hexitnz/resolve-linux-aac-full](https://github.com/hexitnz/resolve-linux-aac-full) (GPL-2.0-only)
* **Bazzite Container Setup:** `davincibox` (`ghcr.io/zelikos/davincibox-opencl`)