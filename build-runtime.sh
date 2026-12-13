#!/usr/bin/env bash
set -euo pipefail
umask 077
root=$(cd -- "$(dirname -- "$0")" && pwd -P)
out="$root/runtime"
if [[ -e "$out" || -L "$out" ]]; then
    echo "Move the previous runtime directory aside first." >&2
    exit 2
fi
need_file() { [[ -s "$1" && -f "$1" ]] || { echo "Missing file $1" >&2; exit 2; }; }
start_build() {
    command -v git >/dev/null
    docker info >/dev/null
    work=$(mktemp -d /tmp/frame-build.XXXXXXXX)
    echo "Working in $work. You can remove this directory after the build."
    python3 "$root/prepare-source.py" "$work/source"
    cd "$work/source"
    export JOBS="${JOBS:-2}"
}
need_file "${1:?Pass the directory containing default.xbe}/default.xbe"
xbe=$(realpath "$1/default.xbe")
start_build
export DOCKER_HOST="${DOCKER_HOST:-$(docker context inspect --format '{{.Endpoints.docker.Host}}')}"
export FO2_FRAME_IMAGE=flatout2-frame
docker build --platform linux/arm64 -t "$FO2_FRAME_IMAGE" "$root/toolchain"
python3 -m venv "$work/.venv"
"$work/.venv/bin/python" -m pip install capstone==5.0.6 pefile==2024.8.26
cp "$xbe" "$work/default.xbe"
FO2_XBE="$work/default.xbe" bash tools/frame/regen.sh
bash tools/frame/build.sh all
cp -R build-frame/package/FlatOut2VR "$work/output"
cp -R "$work/output" "$out"
echo "Copy $out and the installer to the headset. Keep the runtime private."
