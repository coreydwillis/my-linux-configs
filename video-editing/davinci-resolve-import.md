# Importing Videos Into DaVinci Resolve on Linux

> **Using DaVinci Resolve Studio?** You do **not** need to convert AAC audio files to WAV anymore. Follow [Enable AAC Playback and Export on Bazzite Linux](davinci_resolve_studio_aac_support_on_bazzite_linux.md) to play AAC audio directly on the timeline and export MP4 with AAC.
>
> Use the OBS recording tips and FFmpeg conversion scripts below if you are on **DaVinci Resolve Free** (which disables third-party `IOPlugins` and native H.264/H.265/AAC decoding on Linux) or want to record directly in PCM audio.

## Requirements (For Conversion Scripts)

Install `ffmpeg`:

* **Bazzite:** Pre-installed (or available inside Distrobox containers)
* **Fedora:** `sudo dnf install ffmpeg ffmpeg-free` (or full `ffmpeg` via RPM Fusion)
* **Arch:** `sudo pacman -S ffmpeg`
* **Debian / Ubuntu:** `sudo apt install ffmpeg`

## Recording in OBS for Smooth Editing

Go to **Settings -> Output -> Recording**:

### Option A: Standard Output
* **Recording Format:** `MOV` (or `MKV` with automatic remuxing)
* **Audio Encoder:** `FFmpeg PCM` (uncompressed audio that works natively in Resolve Free and Studio)
* **Video Encoder:** Select your GPU hardware encoder (VAAPI / NVENC) or software encoder.

### Option B: Custom Output (FFmpeg)
1. Change **Type** to `Custom Output (FFmpeg)`.
2. Set **Container Format** to `mov`.
3. Set **Video Encoder** to `mpeg4` (or `prores_ks` for higher quality).
4. Set **Audio Encoder** to `pcm_s16le`.

---

## Conversion Scripts (DaVinci Resolve Free / Fallback)

Place the script you need in the folder containing your media, mark it executable (`chmod +x script.sh`), and run it (`./script.sh`).

### Convert MP4 to ProRes MOV + PCM Audio (DaVinci Resolve Free)

* [Download `mp4_to_mov.sh`](ffmpeg-scripts/mp4_to_mov.sh)

```bash
#!/bin/bash
for i in *.mp4; do
  [ -e "$i" ] || continue
  filename="${i%.mp4}"
  ffmpeg -i "$i" \
    -c:v prores_ks -profile:v 3 -qscale:v 9 \
    -c:a pcm_s16le \
    "${filename}_prores.mov"
done
```

### Extract AAC Audio to WAV (Fallback Only)

Only needed if you are not using the Studio AAC decoder plugin:

* [Download `mkv_to_wav.sh`](ffmpeg-scripts/mkv_to_wav.sh)
* [Download `mp4_to_wav.sh`](ffmpeg-scripts/mp4_to_wav.sh)
* [Download `mp4_to_wav_single.sh`](ffmpeg-scripts/mp4_to_wav_single.sh)

```bash
#!/bin/bash
for i in *.mp4; do
  [ -e "$i" ] || continue
  filename="${i%.mp4}"
  ffmpeg -i "$i" -vn -acodec pcm_s16le "${filename}.wav"
done
```
