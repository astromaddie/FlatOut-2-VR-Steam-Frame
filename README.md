# FlatOut 2 VR for Steam Frame

I added OpenXR to the original Xbox version of FlatOut 2. The race camera uses both eyes and tracks your head. Menus appear on a screen in front of you.

## What you’ll need

Extract your own original Xbox disc. Keep `default.xbe`, `flatout2.bfs` and `Data/` together in a writable folder. The PC edition uses different files. Use the same dump for the build and the install.

Download [`FlatOut-2-VR-Steam-Frame-v0.1.0-installer.zip`](https://github.com/astromaddie/FlatOut-2-VR-Steam-Frame/releases) and `SHA256SUMS`. I haven’t included any game data. In the download folder, run `sha256sum --ignore-missing -c SHA256SUMS` and check that the installer says `OK`. Extract the ZIP.

## Build your copy

I’ve included the build tools in the installer ZIP. The executable depends on code generated from your own game, so you’ll need to make it locally. Run the command from the extracted folder with Git and Python 3.11 or later installed.

Use Linux with Docker, Python 3 and its venv module. Docker must be able to run Linux ARM64 containers. The script works on a copy of `default.xbe` so the analysis files stay outside your game directory.

```sh
bash build-runtime.sh "$HOME/Games/FlatOut 2"
```

Copy the extracted installer folder, including its new `runtime` directory, to the Frame. Keep the generated files private. You can also pass `--runtime "/path/to/runtime"` to the installer if you already have the matching ARM64 build. The build script prints the temporary PC workspace path so you can remove it after copying the output.

## Install on the Frame

Keep the game files outside `~/Games/FramePorts`. The installer links to them in place. In Desktop Mode, exit Steam completely. Open a terminal in the extracted folder, adjust the path below and run

```sh
bash install.sh --check
bash install.sh --data "$HOME/Games/FlatOut 2"
```

The first command checks the download. The second installs to `~/Games/FramePorts/FlatOut2VR` and adds VR shortcuts to each signed-in Steam profile. Restart Steam and look in your library. To leave Steam’s files alone, add `--no-shortcut` and use the printed paths to add the scripts as non-Steam VR games. Choose Steam Linux Runtime 4 ARM64.

## Playing

Start the game from Steam for controller input. Menu acts as Start. Tap View for Back or hold it for a second to recentre. The bumpers map to the Xbox Black and White buttons. Back up `UDATA` when moving the game.

Your saves and settings live in `UDATA inside your extracted game directory`.

## Updates and removal

Close the game and Steam. Rerun the installer from a new download, with the new runtime. It remembers your game paths. The previous program stays in a timestamped `.previous-*` folder. To roll back, move the new folder aside and rename that backup to `FlatOut2VR`. The installer also backs up any Steam files it changes.

To uninstall, remove the non-Steam shortcuts and the `FlatOut2VR` folder under `~/Games/FramePorts`. Keep your original game files and saves.

## Source

I based this on [antoxa2584x/flatout2-sw](https://github.com/antoxa2584x/flatout2-sw/tree/a89f73d64ab57c2c97ccbb4d31b5aa5b64bd7f21). See [the release source](https://github.com/astromaddie/FlatOut-2-VR-Steam-Frame/tree/release) for the build notes, patch and licences. The game and its assets belong to their respective owners.
