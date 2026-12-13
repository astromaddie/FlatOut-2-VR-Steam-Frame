# Building FlatOut 2 VR

The release is based on [antoxa2584x/flatout2-sw at `a89f73d64ab5`](https://github.com/antoxa2584x/flatout2-sw/tree/a89f73d64ab57c2c97ccbb4d31b5aa5b64bd7f21). The exact base and patch digest are in [source.json](source.json).

For a source review, open a terminal here and run

```sh
python3 prepare-source.py source
git -C source diff --cached --stat
```

This creates a new directory, checks out the pinned revision and stages the Frame patch. It also fetches the required submodules. Use `--skip-submodules` for a shorter review. The runtime builder below prepares its own fresh source directory. Run it alongside this file.

Use Linux with Docker, Python 3 and its venv module. Docker must be able to run Linux ARM64 containers. The script works on a copy of `default.xbe` so the analysis files stay outside your game directory.

```sh
bash build-runtime.sh "$HOME/Games/FlatOut 2"
```

## Credits

The Frame Dockerfile and SDL patch come from Takedawn revision 49f76f459a438efe0cd9d19ba352a1f073197ea0. See toolchain/LICENSE. The Dockerfile pins SDL3 3.4.18, sdl2-compat 2.32.74 and OpenXR 1.1.63.

Keep the game files outside the checkout. The installer needs Python 3.11 or newer and Bash on SteamOS.
