---
title: Welcome
description: Practical Linux and Bazzite guides, helper scripts, and dedicated tools for video editing, photography, and gaming.
---

<div class="hero">
  <span class="hero-badge">Bazzite Linux + Content Creation + Gaming</span>
  <h1>Linux &amp; Bazzite Setup Hub</h1>
  <p class="hero-lead">
    Practical, tested guides, scripts, and companion tools to make Linux (especially Bazzite) smooth for video editing, photography workflows, and PC gaming.
  </p>
  <div class="hero-actions">
    <a class="btn btn-primary" href="{{ '/video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.html' | relative_url }}">DaVinci Resolve AAC Setup</a>
    <a class="btn btn-secondary" href="{{ site.resolve_aac_site }}">resolve-aac CLI Docs</a>
  </div>
</div>

## Start Here: Featured Bazzite Workflows

<div class="card-grid">
  <a class="card" href="{{ '/video-editing/davinci_resolve_studio_aac_support_on_bazzite_linux.html' | relative_url }}">
    <h3>DaVinci Resolve Studio AAC Support</h3>
    <p>Enable native AAC timeline playback and MP4 AAC export on Bazzite (<code>davincibox</code>) without transcoding media.</p>
  </a>
  <a class="card" href="{{ site.resolve_aac_site }}">
    <h3>resolve-aac-linux (Dedicated Tool)</h3>
    <p>Zero-dependency Python CLI with <code>doctor</code>, <code>install</code>, fast post-update <code>reapply</code>, and manual fallbacks.</p>
  </a>
  <a class="card" href="{{ '/exif-data/amok_exif_sorter_setup_guide_for_bazzite_linux.html' | relative_url }}">
    <h3>AmoK Exif Sorter on Bazzite</h3>
    <p>Install via AppImage and Gear Lever, including the fix for cached ARM64 SWT silent launch failures.</p>
  </a>
  <a class="card" href="{{ '/games/tools.html' | relative_url }}">
    <h3>Gaming Tools &amp; Mod Managers</h3>
    <p>Launchers, Proton utilities, upscaling tools, and native Linux mod managers for Bazzite and Arch.</p>
  </a>
</div>

---

## Browse All Guides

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
* [Hyprland Recommended Dotfiles](hyprland/dotfiles.md)
* [Arch Linux Reference Package List](packages/all-packages.md)
