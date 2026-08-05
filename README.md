# Create + MineColonies (Forge 1.20.1)

A [packwiz](https://packwiz.infra.link/) modpack: Create 6.0.8 + MineColonies
1.1.1274 + CC: Tweaked / Advanced Peripherals, with QoL and performance mods.
Minecraft 1.20.1, Forge 47.4.10, 28 mods. This repo is the single source of
truth — servers and clients both sync from it, so everyone stays on identical
versions.

Pack URL (what installers consume):

    https://raw.githubusercontent.com/kennedymindeman/create-minecolonies-pack/main/pack.toml

## Running a server

Requirements: Java 17, ~4 GB RAM to spare, TCP 25565 open (plus UDP 24454 if
you want Simple Voice Chat's proximity voice).

```sh
mkdir server && cd server
curl -O https://maven.minecraftforge.net/net/minecraftforge/forge/1.20.1-47.4.10/forge-1.20.1-47.4.10-installer.jar
java -jar forge-1.20.1-47.4.10-installer.jar --installServer
echo "eula=true" > eula.txt        # after reading https://aka.ms/MinecraftEULA
curl -O https://raw.githubusercontent.com/kennedymindeman/create-minecolonies-pack/main/server/start.sh
chmod +x start.sh
./start.sh
```

`start.sh` re-syncs mods from this repo on every launch (client-only mods are
skipped automatically), then starts Forge. To update the server after a pack
change: restart it. Set RAM in `user_jvm_args.txt` (e.g. `-Xmx4G`).

## Joining as a player (Prism Launcher)

1. New instance → Minecraft 1.20.1 → install Forge 47.4.10.
2. Edit instance → Settings → Custom commands → Pre-launch command:

       "$INST_JAVA" -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/kennedymindeman/create-minecolonies-pack/main/pack.toml

3. Drop [packwiz-installer-bootstrap.jar](https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar)
   into the instance's `minecraft/` folder.
4. Launch. Mods download/update automatically before every start.

## Editing the pack

Install packwiz, then in a checkout:

```sh
packwiz mr add <modrinth-slug>       # add a mod from Modrinth
packwiz cf add <curseforge-slug>     # add a mod from CurseForge
packwiz update <name> / packwiz remove <name>
packwiz refresh                      # rebuild index after manual edits
```

Commit and push; servers and clients pick the change up on next start. To make
a different pack (e.g. your own custom list), copy this repo's layout:
`packwiz init`, add mods, push, and point `start.sh`'s `PACK_URL` at the new
repo's `pack.toml`.
