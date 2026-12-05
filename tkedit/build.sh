#!/bin/sh
# build.sh -- build tkEdit, tkedit/bin/tkedit, from a tiko-lang source tree (a git clone or
# GitHub's "Download ZIP"), on Linux (x86-64, arm64) and macOS (Apple Silicon). The Windows peer
# is build.bat.
#
#   sh tkedit/build.sh [tiko, or the toolchain folder that holds bin/tiko]
#
# NEEDS
#   - a tiko toolchain OF THE SAME VERSION as this source tree: the archive for this system from
#     https://github.com/PaulSquires/tiko-lang/releases, unpacked anywhere. A source tree has no
#     vendor binaries (SDL3, tkControls' scintk, ...); the toolchain's pkg/vendor has them.
#   - clang 18 or newer, as tiko's README says: /usr/bin/clang on Linux, Homebrew's
#     /opt/homebrew/opt/llvm/bin/clang on macOS, or TIKO_CLANG.
#   - macOS: Xcode's Command Line Tools, and a downloaded toolchain's quarantine cleared:
#     xattr -dr com.apple.quarantine <the toolchain folder>
#
# THE COMPILER, the first found: the argument; TIKO_EXE; tiko on PATH; toolchains/tiko-<host>
# in this tree (what build/package.sh makes).
#
# TWO STEPS, BOTH WITH THAT ONE COMPILER and its own inc/ and pkg/:
#   1. the editor's scanner as the static archive bin/parser_<os>_<arch>.a -- what
#      'build/build.sh Release --lib' makes. It carries the compiler's std modules, and at
#      tkEdit's link each std module must be one copy, so the compiler that builds tkEdit
#      builds it too (tkedit/src/svc/parser).
#   2. 'tiko build --profile release' in src/app, which writes tkedit/bin/tkedit.

set -e

TK=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$TK/.." && pwd)

case "$(uname -s)" in
    Linux)  OS=linux ;;
    Darwin) OS=macos ;;
    *) echo "build: this is for Linux and macOS; on Windows run tkedit\\build.bat" >&2; exit 2 ;;
esac
case "$(uname -m)" in
    arm64|aarch64) ARCH=arm64 ;;
    x86_64|amd64)  ARCH=x86_64 ;;
    *) echo "build: no tiko toolchain for $(uname -m)" >&2; exit 2 ;;
esac
HOST=$OS
[ "$OS" = linux ] && [ "$ARCH" = arm64 ] && HOST=linux-arm64

nocompiler( ) {
    echo "build: no tiko compiler. Download the toolchain for this system from" >&2
    echo "build:   https://github.com/PaulSquires/tiko-lang/releases" >&2
    echo "build: unpack it anywhere, and run:  sh tkedit/build.sh /path/to/the/toolchain" >&2
    echo "build: or set TIKO_EXE, or put its bin/ on PATH." >&2
    exit 3
}

TIKO=
if [ -n "${1:-}" ]; then
    if [ -d "$1" ]; then
        for c in "$1/bin/tiko" "$1/tiko"; do
            if [ -z "$TIKO" ] && [ -f "$c" ]; then TIKO=$c; fi
        done
        [ -n "$TIKO" ] || { echo "build: no tiko in $1 (bin/tiko)" >&2; exit 3; }
    else
        TIKO=$1
    fi
fi
[ -n "$TIKO" ] || TIKO=${TIKO_EXE:-}
[ -n "$TIKO" ] || TIKO=$(command -v tiko 2>/dev/null || true)
if [ -z "$TIKO" ] && [ -x "$ROOT/toolchains/tiko-$HOST/bin/tiko" ]; then
    TIKO=$ROOT/toolchains/tiko-$HOST/bin/tiko
fi
[ -n "$TIKO" ] || nocompiler
TIKO=$(cd "$(dirname "$TIKO")" && pwd)/$(basename "$TIKO")
[ -x "$TIKO" ] || { echo "build: $TIKO is not an executable tiko" >&2; exit 3; }

# The toolchain's own headers and packages, never a tree's: TIKO_PKG would put this tree's pkg/
# first, whose vendor/ has headers and no binaries.
unset TIKO_PKG TIKO_INCLUDE
TIKO_MODCACHE=$TK/out/modcache; export TIKO_MODCACHE

# LINUX'S CLANG UNDER A VERSIONED NAME: Ubuntu's 'apt install clang-18' and apt.llvm.org give
# clang-NN and no plain clang, which tiko looks for. The newest clang-NN (18 or newer) then
# becomes TIKO_CLANG, unless TIKO_CLANG says otherwise.
if [ "$OS" = linux ] && [ -z "${TIKO_CLANG:-}" ] && [ ! -x /usr/bin/clang ] && ! command -v clang >/dev/null 2>&1; then
    for c in $(ls /usr/bin/clang-[0-9]* 2>/dev/null | grep -E '/clang-[0-9]+$' | sort -t- -k2 -n -r); do
        n=${c##*-}
        if [ "$n" -ge 18 ]; then TIKO_CLANG=$c; export TIKO_CLANG; echo "build: clang     $c (TIKO_CLANG)"; break; fi
    done
fi

TIKOVER=$("$TIKO" --version 2>/dev/null | head -1) || TIKOVER=
TKVER=$(sed -n 's/^version *= *"\(.*\)"/\1/p' "$TK/src/app/tiko.toml" | head -1)
echo "build: compiler  $TIKO  [$TIKOVER]"
echo "build: tkEdit    $TKVER"
[ "$TIKOVER" = "tiko $TKVER" ] || \
    echo "build: WARNING: this source tree is tkEdit $TKVER -- use the tiko $TKVER toolchain if the build fails"

# 1. THE SCANNER: build/sources.txt less its first entry, the compiler's main module.
SRCS=$(grep -v '^[[:space:]]*#' "$ROOT/build/sources.txt" | grep -v '^[[:space:]]*$' | tail -n +2)
LIB=bin/parser_${OS}_${ARCH}.a
mkdir -p "$ROOT/bin"
rm -f "$ROOT/$LIB"
echo "build: $LIB"
# shellcheck disable=SC2086   # one argument per source, as build/build.sh passes them
( cd "$ROOT" && "$TIKO" -lib $SRCS src/api/tikoparser.tiko -i src -O2 -mt -o "$LIB" ) || {
    echo "build: FAILED: the scanner archive did not build" >&2; exit 1; }
[ -f "$ROOT/$LIB" ] || { echo "build: FAILED: no $LIB" >&2; exit 1; }

# 2. tkEdit.
mkdir -p "$TK/bin"
echo "build: tkedit"
( cd "$TK/src/app" && "$TIKO" build --profile release ) || {
    echo "build: FAILED: tkEdit did not build -- it needs clang 18+ (TIKO_CLANG) and a toolchain" >&2
    echo "build: of the same version as this tree" >&2
    exit 1; }
[ -f "$TK/bin/tkedit" ] || { echo "build: FAILED: no $TK/bin/tkedit" >&2; exit 1; }
echo "build: ok -- $TK/bin/tkedit"
