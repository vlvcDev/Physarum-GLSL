#!/usr/bin/env bash
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
release=0.12.1
sdk_name="of_v${release}_linux64_gcc6_release"
sdk_url="https://github.com/openframeworks/openFrameworks/releases/download/${release}/${sdk_name}.tar.gz"
sdk_sha256=d6c1dcab777665b2aa63e5e3d9122cc116f096b3421db3493f795a621b399c63
makefile=libs/openFrameworksCompiled/project/makefileCommon/compile.project.mk
jobs=${JOBS:-4}
download=ask
mode=run

fail() { printf 'Physarum: %s\n' "$*" >&2; exit 1; }
usage() {
    cat <<'HELP'
Usage: ./run.sh [--download-sdk] [--build-only | --smoke-test]

Build and run the Physarum simulation on x86-64 Linux (Ubuntu 24.04 target).
Set OF_ROOT to use your own openFrameworks 0.12.1 SDK.
Otherwise the launcher can download the pinned SDK to its user cache.
--download-sdk  Allow the SDK download without an interactive prompt.
--build-only    Compile without opening a window.
--smoke-test    Open a window, verify visible trails, and exit.
JOBS sets the number of make jobs (default: 4).
HELP
}
set_mode() {
    [[ $mode == run ]] || fail "Choose only one of --build-only and --smoke-test."
    mode=$1
}
while (($#)); do
    case $1 in
        --download-sdk) download=yes ;;
        --build-only) set_mode build ;;
        --smoke-test) set_mode smoke ;;
        -h|--help) usage; exit 0 ;;
        *) fail "Unknown option: $1 (see --help)." ;;
    esac
    shift
done

[[ $(uname -s) == Linux && $(uname -m) == x86_64 ]] ||
    fail "This launcher targets x86-64 Linux."
[[ $jobs =~ ^[1-9][0-9]*$ ]] || fail "JOBS must be a positive integer."
if [[ $mode != build && -z ${DISPLAY:-} && -z ${WAYLAND_DISPLAY:-} ]]; then
    fail "No graphical display. Run from a desktop, use Xvfb, or use --build-only."
fi
if [[ $repo =~ [[:space:]] ]]; then
    fail "openFrameworks makefiles need a checkout path without spaces: $repo"
fi

missing=()
for tool in g++ make pkg-config ld.bfd; do
    command -v "$tool" >/dev/null || missing+=("$tool")
done
if command -v pkg-config >/dev/null; then
    for lib in cairo zlib gstreamer-app-1.0 gstreamer-video-1.0 libudev freetype2 \
        fontconfig sndfile openal openssl libcurl glfw3 rtaudio libpulse-simple \
        alsa gl glu glew gtk+-3.0; do
        pkg-config --exists "$lib" || missing+=("$lib")
    done
fi
if ((${#missing[@]})); then
    printf 'Physarum: missing build dependencies: %s\n' "${missing[*]}" >&2
    printf 'On Ubuntu 24.04, install them with:\n  sudo apt-get update\n  xargs -a %q sudo apt-get install -y\n' \
        "$repo/scripts/ubuntu-deps.txt" >&2
    exit 1
fi

if [[ -n ${OF_ROOT:-} ]]; then
    sdk=$(cd -- "$OF_ROOT" 2>/dev/null && pwd -P) ||
        fail "OF_ROOT is not a directory: $OF_ROOT"
    [[ -f $sdk/$makefile ]] || fail "OF_ROOT is not an openFrameworks SDK: $sdk"
else
    cache=${XDG_CACHE_HOME:-"$HOME/.cache"}/physarum
    mkdir -p -- "$cache"
    cache=$(cd -- "$cache" && pwd -P)
    sdk="$cache/$sdk_name"
    if [[ $sdk =~ [[:space:]] ]]; then
        fail "Set XDG_CACHE_HOME or OF_ROOT to a path without spaces."
    fi
    if [[ ! -f $sdk/$makefile ]]; then
        if [[ $download != yes ]]; then
            [[ -t 0 ]] || fail "No SDK found. Set OF_ROOT or pass --download-sdk."
            printf 'Download openFrameworks %s (~340 MiB) to %s? [y/N] ' "$release" "$cache"
            read -r answer || answer=
            [[ $answer == [yY] || $answer == [yY][eE][sS] ]] || exit 1
        fi
        command -v curl >/dev/null || fail "Install curl, or set OF_ROOT to an existing SDK."
        tmp=$(mktemp -d "$cache/.download.XXXXXX")
        trap 'rm -rf -- "$tmp"' EXIT
        curl --fail --location --retry 2 --proto '=https' --output "$tmp/sdk.tar.gz" "$sdk_url"
        (cd -- "$tmp" && printf '%s  sdk.tar.gz\n' "$sdk_sha256" | sha256sum --check --status) ||
            fail "SDK checksum mismatch; the archive was not extracted."
        tar -xzf "$tmp/sdk.tar.gz" -C "$tmp"
        [[ -f $tmp/$sdk_name/$makefile ]] || fail "Unexpected SDK archive layout."
        # Publish only a complete SDK. A concurrent downloader may have won the race.
        if ! mv -T -- "$tmp/$sdk_name" "$sdk"; then
            [[ -f $sdk/$makefile ]] || fail "Could not install the SDK at $sdk."
        fi
    fi
fi
if [[ $sdk =~ [[:space:]] ]]; then
    fail "openFrameworks makefiles need an OF_ROOT path without spaces: $sdk"
fi
printf 'Physarum: building with openFrameworks at %s\n' "$sdk"
make -C "$repo" -j"$jobs" "OF_ROOT=$sdk" Release
[[ $mode != build ]] || exit 0
cd -- "$repo/bin"
if [[ $mode == smoke ]]; then
    exec ./physarum --smoke-test
fi
exec ./physarum
