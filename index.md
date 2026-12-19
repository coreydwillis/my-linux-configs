---
title: Home
description: Setup guides, scripts, and small tools for Bazzite and Linux.
---

<div class="hero">
  <div class="hero-header">
    <img class="hero-icon" src="{{ '/assets/img/icon.svg' | relative_url }}" alt="Linux & Bazzite Configs icon">
    <div>
      <span class="hero-badge">Bazzite Linux / Video Editing / Gaming</span>
      <h1>Linux &amp; Bazzite Configs</h1>
    </div>
  </div>
  <p class="hero-lead">
    Setup notes, scripts, and small tools for running Bazzite and Linux for video editing, photo organization, and gaming.
  </p>
  <div class="hero-actions">
    <a class="btn btn-primary" href="{{ '/apps/recommended-apps.html' | relative_url }}">Recommended Apps</a>
    <a class="btn btn-secondary" href="{{ '/video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.html' | relative_url }}">DaVinci Resolve AAC Setup</a>
    <a class="btn btn-secondary" href="{{ '/games/dark-corners-of-the-earth.html' | relative_url }}">Dark Corners of the Earth</a>
  </div>
</div>

## Common Guides &amp; Projects

<div class="card-grid">
  <a class="card" href="{{ site.resolve_aac_site }}">
    <div class="card-head">
      <img class="card-icon" src="{{ '/assets/img/resolve-aac.svg' | relative_url }}" alt="">
      <h3>Resolve AAC for Linux</h3>
    </div>
    <p>Python CLI for installing, checking, and reapplying DaVinci Resolve Studio AAC playback and export plugins on Bazzite and Linux.</p>
  </a>
  <a class="card" href="{{ '/games/dark-corners-of-the-earth.html' | relative_url }}">
    <div class="card-head">
      <img class="card-icon" src="{{ '/assets/img/dcote-launcher.svg' | relative_url }}" alt="">
      <h3>Dark Corners of the Earth (Linux)</h3>
    </div>
    <p>Native Linux launcher, static recompilation runtime, and 3D Mod Studio for Call of Cthulhu: Dark Corners of the Earth.</p>
  </a>
  <a class="card" href="{{ '/games/psychonauts.html' | relative_url }}">
    <div class="card-head">
      <img class="card-icon" src="{{ '/assets/img/psychonauts-launcher.svg' | relative_url }}" alt="">
      <h3>Psychonauts (Linux)</h3>
    </div>
    <p>Modern display, controller, and graphics fixes plus online multiplayer for the original Psychonauts (2005) on Bazzite and Steam Deck.</p>
  </a>
  <a class="card" href="https://coreydwillis.github.io/nebula-gog/">
    <div class="card-head">
      <img class="card-icon" src="{{ '/assets/img/nebula.svg' | relative_url }}" alt="">
      <h3>Nebula (GOG on Linux)</h3>
    </div>
    <p>A GOG library app for Linux and Steam Deck: install games, sync cloud saves and achievements, run Windows games with Proton, and add them to Steam.</p>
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
* [Recommended Apps for Bazzite and Linux (Bazaar / Flatpak, AppImage, Homebrew, &amp; Special Setups)](apps/recommended-apps.md)
* [Gaming Tools &amp; Launchers (Bazzite &amp; Arch)](games/tools.md)
* [Installing Game Mods on Linux (Limo, Lutris, Manual)](games/mods.md)
* [Call of Cthulhu: Dark Corners of the Earth on Linux (Launcher, Native Recomp, Modding)](games/dark-corners-of-the-earth.md)
* [Psychonauts on Linux (Launcher, Online Multiplayer, Nebula)](games/psychonauts.md)
* [Nebula: GOG Library App for Linux](https://coreydwillis.github.io/nebula-gog/)
* [Hyprland Recommended Dotfiles](hyprland/dotfiles.md)
* [Arch Linux Reference Package List](packages/all-packages.md)
