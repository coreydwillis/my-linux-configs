# Running Affinity Apps on Linux

Affinity Photo, Designer, and Publisher do not have native Linux builds, but they can run through community-maintained Wine prefixes and helper scripts.

## Community Guides and Installers

* **Ryzendew's AffinityOnLinux:** [github.com/ryzendew/AffinityOnLinux](https://github.com/ryzendew/AffinityOnLinux)
* **Twig6943's Guide:** [github.com/Twig6943/AffinityonLinux](https://github.com/Twig6943/AffinityonLinux)

> **Tip:** Always review remote shell scripts before running them, and check the upstream repository's README for the latest installer instructions and Wine version requirements.

## Quick-Install Scripts (Ryzendew)

### Affinity Photo
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ryzendew/AffinityOnLinux/refs/heads/main/AffinityScripts/AffinityPhoto.sh)"
```

### Affinity Designer
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ryzendew/AffinityOnLinux/refs/heads/main/AffinityScripts/AffinityDesigner.sh)"
```

### Affinity Publisher
```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/ryzendew/AffinityOnLinux/refs/heads/main/AffinityScripts/AffinityPublisher.sh)"
```
