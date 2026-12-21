---
title: Psychonauts on Linux
description: Play the original Psychonauts (2005) on Linux and Steam Deck with modern fixes, online multiplayer, and a GOG library app.
---

# Psychonauts on Linux

Tools for playing the original **Psychonauts** (2005) on Bazzite, SteamOS, and other Linux systems. They also work on Windows and macOS. No game files are included in any of these projects. You need your own copy of the game from GOG or Steam.

<div class="card-grid">
  <a class="card" href="https://coreydwillis.github.io/psychonauts-launcher/">
    <div class="card-head">
      <img class="card-icon" src="../assets/img/psychonauts-launcher.svg" alt="">
      <h3>Psychonauts Launcher</h3>
    </div>
    <p>Fix the zoomed or cropped screen, pick any resolution, fix the spinning controller camera, use modern button layouts, and push the graphics further. Start here.</p>
  </a>
  <a class="card" href="https://coreydwillis.github.io/psycoopdx/">
    <div class="card-head">
      <img class="card-icon" src="../assets/img/psycoopdx.svg" alt="">
      <h3>psycoopdx</h3>
    </div>
    <p>Online multiplayer for the original Psychonauts. Play the story together with shared progress, pick from 100 characters, and try 15 party modes. Crossplay with Windows and Mac.</p>
  </a>
  <a class="card" href="https://coreydwillis.github.io/nebula-gog/">
    <div class="card-head">
      <img class="card-icon" src="../assets/img/nebula.svg" alt="">
      <h3>Nebula</h3>
    </div>
    <p>A GOG library app for Linux and Steam Deck. Install GOG games, sync cloud saves, and add them to Steam. It sets up Psychonauts Launcher and psycoopdx for you.</p>
  </a>
</div>

## Quick Start on Bazzite or Steam Deck

1. Install *Psychonauts* from GOG (Nebula makes this easy) or Steam.
2. Install **Psychonauts Launcher** from its [Releases page](https://github.com/coreydwillis/psychonauts-launcher/releases/latest), or let Nebula install it for you.
3. Open Psychonauts Launcher, pick your resolution, and click **Play**.
4. Want to play with friends? Install **psycoopdx** from its [Releases page](https://github.com/coreydwillis/psycoopdx/releases/latest). It picks up your Psychonauts Launcher settings automatically.

All three apps ship as Flatpaks. You can install a downloaded `.flatpak` file by double-clicking it, or from a terminal:

```bash
flatpak install --user ./<downloaded-file>.flatpak
```

## GitHub Repositories

* **Display, graphics, and controls:** [coreydwillis/psychonauts-launcher](https://github.com/coreydwillis/psychonauts-launcher) ([Docs Website](https://coreydwillis.github.io/psychonauts-launcher/))
* **Online multiplayer:** [coreydwillis/psycoopdx](https://github.com/coreydwillis/psycoopdx) ([Docs Website](https://coreydwillis.github.io/psycoopdx/))
* **GOG library app:** [coreydwillis/nebula-gog](https://github.com/coreydwillis/nebula-gog) ([Docs Website](https://coreydwillis.github.io/nebula-gog/))
