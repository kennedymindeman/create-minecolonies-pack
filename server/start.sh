#!/bin/sh
# Create + MineColonies server launcher.
# Syncs mods from the packwiz repo, then starts Forge.
# First-time setup (run once in this directory):
#   1. java -jar forge-1.20.1-47.4.10-installer.jar --installServer
#   2. echo "eula=true" > eula.txt   (after reading https://aka.ms/MinecraftEULA)
# After that, ./start.sh is all you run. Requires Java 17.
set -e
cd "$(dirname "$0")"

PACK_URL="${PACK_URL:-https://raw.githubusercontent.com/kennedymindeman/create-minecolonies-pack/main/pack.toml}"
BOOTSTRAP=packwiz-installer-bootstrap.jar

if [ ! -f "$BOOTSTRAP" ]; then
    curl -fsSL -o "$BOOTSTRAP" \
        https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar
fi

java -jar "$BOOTSTRAP" -g -s server "$PACK_URL"
exec ./run.sh nogui
