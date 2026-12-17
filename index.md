---
title: Home
description: Setup guides, scripts, and small tools for Bazzite and Linux.
---

<div class="hero">
  <span class="hero-badge">Bazzite Linux / Video Editing / Gaming</span>
  <h1>Linux &amp; Bazzite Configs</h1>
  <p class="hero-lead">
    Setup notes, scripts, and small tools for running Bazzite and Linux for video editing, photo organization, and gaming.
  </p>
  <div class="hero-actions">
    <a class="btn btn-primary" href="{{ '/video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.html' | relative_url }}">DaVinci Resolve AAC Setup</a>
    <a class="btn btn-secondary" href="{{ site.resolve_aac_site }}">Resolve AAC for Linux</a>
  </div>
</div>

## Common Guides

<div class="card-grid">
  <a class="card" href="{{ '/video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.html' | relative_url }}">
    <h3>DaVinci Resolve Studio AAC Support</h3>
    <p>Add AAC timeline playback and MP4 AAC export on Bazzite (<code>davincibox</code>) without transcoding footage.</p>
  </a>
  <a class="card" href="{{ site.resolve_aac_site }}">
    <h3>resolve-aac-linux</h3>
    <p>Python CLI for installing, checking, and reapplying DaVinci Resolve AAC plugins across updates.</p>
  </a>
  <a class="card" href="{{ '/exif-data/amok_exif_sorter_setup_guide_for_bazzite_linux.html' | relative_url }}">
    <h3>AmoK Exif Sorter on Bazzite</h3>
    <p>Rename photos and videos using their actual capture date/time for chronological sorting in DaVinci Resolve (Windows, macOS, Linux).</p>
  </a>
  <a class="card" href="{{ '/games/tools.html' | relative_url }}">
    <h3>Gaming Tools &amp; Mod Managers</h3>
    <p>Launchers, Proton tools, upscaling utilities, and Linux mod managers for Bazzite and Arch.</p>
  </a>
</div>

## All Guides

### Video Editing (DaVinci Resolve)
* [Install DaVinci Resolve (Bazzite, Arch, Fedora)](video-editing/davinci-resolve-install.md)
* [Enable AAC Playback and Export on Bazzite Linux (Studio)](video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.md)
* [Export Plugins for DaVinci Resolve Studio (AAC, FFmpeg, VAAPI)](video-editing/davinci-resolve-export.md)
* [Import Videos &amp; OBS Settings (Resolve Free / Fallback Scripts)](video-editing/davinci-resolve-import.md)

### Photography, EXIF &amp; Image Editing
* [AmoK Exif Sorter Setup Guide (Bazzite Linux)](exif-data/amok_exif_sorter_setup_guide_for_bazzite_linux.md)
* [Image Optimization for Web and Blog Posts (`optimize_images.sh`)](image-editing/web-images.md)
* [Running Affinity Photo, Designer, and Publisher on Linux](image-editing/affinity.md)

### Gaming &amp; Desktop
* [Gaming Tools &amp; Launchers (Bazzite &amp; Arch)](games/tools.md)
* [Installing Game Mods on Linux (Limo, Lutris, Manual)](games/mods.md)
* [Call of Cthulhu: Dark Corners of the Earth on Linux (Launcher, Native Recomp, Modding)](games/dark-corners-of-the-earth.md)
* [Hyprland Recommended Dotfiles](hyprland/dotfiles.md)
* [Arch Linux Reference Package List](packages/all-packages.md)
