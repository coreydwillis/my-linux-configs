# Export Plugins for DaVinci Resolve Studio on Linux

Third-party `IOPlugins` require **DaVinci Resolve Studio** (they are disabled in the free Linux edition).

> **Note for Bazzite (`davincibox`) users:** Place `.dvcp.bundle` folders into `/opt/resolve/IOPlugins/` **inside** the `davincibox` container, not in the host's `/opt/resolve/IOPlugins/` directory.

## 1. AAC Audio Export (and Playback)

For stereo AAC-LC export (`AAC 2.0 (FDK-AAC)`) and AAC timeline playback, follow the dedicated guide:

* [Enable AAC Playback and Export on Bazzite Linux](davinci_resolve_studio_aac_support_on_bazzite_linux.md)

## 2. FFmpeg Video Encoder Plugin

Export H.264, H.265, and AV1 video using CPU or GPU (VAAPI) encoding via FFmpeg.

* **Repository:** [EdvinNilsson/ffmpeg_encoder_plugin](https://github.com/EdvinNilsson/ffmpeg_encoder_plugin)
* **Manual Install:** Download `ffmpeg_encoder_plugin.dvcp.bundle.zip` from Releases and unzip the `.dvcp.bundle` folder into `/opt/resolve/IOPlugins/`.
* **Arch Linux (AUR):**
  ```bash
  paru -S davinci-ffmpeg-encoder-plugin
  ```

## 3. DaVinci Resolve VAAPI Encoder Plugin

Lightweight VAAPI GPU video encoder plugin for AMD and Intel GPUs.

* **Releases:** [nowrep/dvcp-vaapi](https://github.com/nowrep/dvcp-vaapi/releases)
* **Manual Install:** Download `vaapi_encoder.dvcp.bundle.zip` and unzip the `.dvcp.bundle` folder into `/opt/resolve/IOPlugins/`.
