#!/usr/bin/env bash
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
export SDL_VIDEODRIVER="${SDL_VIDEODRIVER:-x11}"
export DISPLAY="${DISPLAY:-:0}"
export NFSU2_GAME_DIR="$here/../game" RECOMP_XR=1
if [[ -n "${LD_PRELOAD:-}" ]]; then
    LD_PRELOAD="$(printf '%s' "$LD_PRELOAD" | tr ': ' '\n\n' | { grep -v gameoverlayrenderer || true; } | paste -sd: -)"
    export LD_PRELOAD
fi
export LD_LIBRARY_PATH="$here/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
cd "$HOME/.local/share/FlatOut2VR"
exec "$here/fo2_recomp" "$@" > run-stdout.txt 2>&1
