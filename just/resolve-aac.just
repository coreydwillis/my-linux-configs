# Bazzite user `just` recipes for DaVinci Resolve Studio AAC support.
#
# Usage:
#   just -f just/resolve-aac.just resolve-aac-doctor
# Or import into your ~/.justfile:
#   import '/path/to/my-linux-configs/just/resolve-aac.just'

# Install or update the resolve-aac CLI into ~/.local/bin
resolve-aac-setup:
    curl -fsSL https://raw.githubusercontent.com/coreydwillis/resolve-aac-linux/main/install-cli.sh | bash

# Inspect Bazzite, davincibox, Resolve version, and AAC plugin health
resolve-aac-doctor:
    resolve-aac doctor --logs

# Build (or reuse cache), check signatures, and install AAC plugins
resolve-aac-install:
    resolve-aac install --keep-builder-image

# Fast reinstall after a DaVinci Resolve Studio update (no rebuild)
resolve-aac-reapply:
    resolve-aac reapply

# Undo the scripted AAC plugin installation
resolve-aac-uninstall:
    resolve-aac uninstall
