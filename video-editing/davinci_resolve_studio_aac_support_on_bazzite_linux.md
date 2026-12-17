# Enabling AAC Playback and Export in DaVinci Resolve Studio on Bazzite Linux

This guide covers how to enable both **AAC audio timeline playback** and **MP4 AAC export** in **DaVinci Resolve Studio** (verified on **21.2.2**) on Bazzite Linux without converting or transcoding your media files first.

It uses the upstream **[hexitnz/resolve-linux-aac-full](https://github.com/hexitnz/resolve-linux-aac-full)** in-memory decoder bridge and FDK-AAC encoder plugins. Resolve's executable, bundled libraries, and project media are never modified on disk.

> **Important:** Never stack `resolve-linux-aac-full` with executable-patching fixes such as `josephg/resolve-aacfix`. Always install onto a stock DaVinci Resolve Studio binary.

## Requirements

* **DaVinci Resolve Studio** (third-party `IOPlugins` are disabled in the free Linux edition).
* **`davincibox`** Distrobox container with Resolve Studio installed at `/opt/resolve` inside the container.
* **Podman** on the Bazzite host (included with Bazzite by default).

---

## Option 1: Automated Setup with `resolve-aac` (Recommended)

The companion **[resolve-aac-linux](https://github.com/coreydwillis/resolve-aac-linux)** CLI automates SDK extraction, Podman building, release caching, signature verification, and `davincibox` installation without waking unrelated containers.

Run from your **Bazzite host terminal** (with DaVinci Resolve Studio closed):

```bash
# 1. Install resolve-aac into ~/.local/bin (persists across Bazzite OS updates)
curl -fsSL https://raw.githubusercontent.com/coreydwillis/resolve-aac-linux/main/install-cli.sh | bash

# 2. Inspect your environment and install the plugins
resolve-aac doctor
resolve-aac install
```

You can also use the optional Bazzite `just` wrapper in [just/resolve-aac.just](../just/resolve-aac.just).

### After a DaVinci Resolve Studio Update

* **Minor update (signatures unchanged):**
  ```bash
  resolve-aac reapply
  ```
  `reapply` verifies signatures with `check-resolve` and restores both plugins from your local cache in seconds.

* **Major update (signatures changed before `sources.json` is updated):**
  Point `resolve-aac` directly at an updated community fork or a downloaded release archive without waiting:
  ```bash
  resolve-aac install --repo https://github.com/<owner>/resolve-linux-aac-full --ref <branch-or-tag>
  # or:
  resolve-aac install --archive ~/Downloads/aac-plugin-release.tar.gz
  ```

* **If no signature fix exists yet:**
  Run `resolve-aac uninstall` (or follow Option 2 below) so Resolve launches cleanly without the hook while waiting for upstream signature updates.

---

## Option 2: Manual Build and Install (Fallback)

Use these exact commands if you prefer running the process manually without the `resolve-aac` CLI.

> **Important:** Run `build.py` on the **Bazzite host** so it can use Podman. Only run `cp`, `install.py check`, and `install.py install` inside `davincibox`.

### 1. Clone the Plugin Repository

On the Bazzite host terminal:

```bash
git clone https://github.com/hexitnz/resolve-linux-aac-full.git "$HOME/resolve-linux-aac-full"
cd "$HOME/resolve-linux-aac-full"
```

### 2. Copy the Resolve CodecPlugin SDK From `davincibox`

Copy the SDK out of the container to a temporary cache folder that the Bazzite host can read:

```bash
mkdir -p "$HOME/.cache/resolve-sdk"
distrobox enter davincibox -- cp -r /opt/resolve/Developer/CodecPlugin "$HOME/.cache/resolve-sdk/"
```

### 3. Build the Plugin Package on the Bazzite Host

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

### 4. Check Compatibility Inside `davincibox`

Close DaVinci Resolve Studio completely, move into `$HOME/aac-plugin-release`, and run the compatibility check against your installed Resolve binary:

```bash
cd "$HOME/aac-plugin-release"
distrobox enter davincibox -- python3 install.py check --root /opt/resolve
```

Wait until you see:

```text
Package checksums and Resolve bridge patterns passed. Other Resolve versions still require playback testing.
```

### 5. Install the Plugin Into `davincibox`

From inside `$HOME/aac-plugin-release`, run the installer inside `davincibox`:

```bash
distrobox enter davincibox -- python3 install.py install --root /opt/resolve
```

You should see:

```text
Installed AAC plugin(s). Relaunch Resolve. Its executable, bundled libraries, and media were not changed.
```

*(If you ever get a permission error writing to `/opt/resolve`, run the command with `sudo python3` instead.)*

### 6. Clean Up the Temporary SDK Copy

Once installed, remove the temporary SDK copy from your cache:

```bash
rm -rf "$HOME/.cache/resolve-sdk"
```

---

## Verify Playback and Export

1. Launch **DaVinci Resolve Studio**.
2. Import an **MP4 file with AAC audio** that has not been imported into that project before (previously imported clips may keep a cached silent waveform).
3. Confirm the audio waveform appears and plays on the timeline.
4. On the **Deliver** page, choose **MP4** and export a short clip using **AAC (FDK-AAC)**, then confirm the exported file plays with audio.

## Troubleshooting and Uninstalling

* **Inspect Resolve plugin logs:**
  ```bash
  resolve-aac doctor --logs
  ```
* **Capture detailed decoder bridge logs** (`RESOLVE_AAC_LOG` expects a writable file path):
  ```bash
  distrobox enter davincibox -- env RESOLVE_AAC_LOG=/tmp/resolve-aac.log /opt/resolve/bin/resolve
  ```
* **Uninstall cleanly:**
  ```bash
  resolve-aac uninstall
  # or manually from $HOME/aac-plugin-release:
  distrobox enter davincibox -- python3 install.py uninstall --root /opt/resolve
  ```

## Credits

* **CLI Wrapper and Bazzite Automation:** [coreydwillis/resolve-aac-linux](https://github.com/coreydwillis/resolve-aac-linux) (MIT)
* **AAC Decoder + Encoder Plugin and In-Memory Bridge:** [hexitnz/resolve-linux-aac-full](https://github.com/hexitnz/resolve-linux-aac-full) (GPL-2.0-only)
* **Bazzite Container Setup:** [zelikos/davincibox](https://github.com/zelikos/davincibox) (`ghcr.io/zelikos/davincibox-opencl`)
