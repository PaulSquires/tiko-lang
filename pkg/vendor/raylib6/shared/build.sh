#!/bin/bash
# Build vendor/raylib6's libraries from raylib 6.2's pinned source, PATCHED. Run by
# build/vendorfetch.sh (the 'script' entries in ../fetch.toml), which downloads and verifies the
# two source archives and passes them as TIKO_VENDOR_INPUTS, in this order:
#
#   raylib  stb
#
# WHY NOT UPSTREAM'S BINARIES: 6.2 is raylib's newest release, and two vulnerabilities in it are
# reached by opening a crafted file. Both are fixed here, and upstream has no build with either:
#   - CVE-2026-89266, in the stb_vorbis 1.22 raylib carries (Ogg files): src/external/stb_vorbis.c
#     is replaced by stb's own 1.25, the same pin as vendor/miniaudio's. raylib's master did the
#     same (b41bdb579);
#   - CVE-2026-145773, in GenImageFontAtlas (fonts): ../patches/, applied in the order of the names.
# Its release libraylib.so.6.2.0 also imports fmod@GLIBC_2.38, fmodf@GLIBC_2.38 and
# hypot(f)@GLIBC_2.35, so a program linking it does not link on glibc < 2.38 (Ubuntu 22.04:
# "undefined reference to 'fmod@GLIBC_2.38'").
#
# LINUX (x86_64, and arm64: docs/tiko-linux-arm64 D-L4-3): upstream's own release build -- 'make
# PLATFORM=PLATFORM_DESKTOP CC=gcc RAYLIB_LIBTYPE=SHARED', then STATIC, in src/, as raylib's
# build_linux.yml runs it: GLFW built in, X11 only. In the shared library every libm symbol newer
# than glibc 2.34 is bound to its oldest version instead (glibc234.h, beside this script), so it
# loads on glibc 2.34 or later whichever host builds it; the build fails if anything newer is
# left. The static archive's references are bound when a program links, against that system's
# libm; the build fails if it wants glibc 2.38's __isoc23_ functions, which an older one has not.
#
# WINDOWS: clang over the seven C files with upstream's Visual Studio project's defines -- the
# desktop platform on GLFW, OpenGL 3.3 -- and the static C runtime, as tiko links. raylib.dll
# exports what raylib.h dllexports (BUILD_LIBTYPE_SHARED), and has upstream's version resource,
# which the source tree carries compiled (raylib.dll.rc.data).
#
# Output, in bin/<host>/ beside this script (bin/linux-arm64/ on arm64 Linux): Linux
# libraylib.so.6.2.0, soname libraylib.so.620, and libraylib.a; Windows raylib.dll and
# raylib_windows_x86_64.a. Built in a scratch directory (the 53 MB unpack and the Makefile's
# 'ln -s' stay off /mnt/c); a finished build is kept in TIKO_VENDOR_CACHE and copied, not redone.
# Incremental: a stamp of the inputs, the patches and this script.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
HOST=${TIKO_VENDOR_HOST:?run me through build/vendorfetch.sh}
CACHE=${TIKO_VENDOR_CACHE:?run me through build/vendorfetch.sh}
set -- $TIKO_VENDOR_INPUTS
[ $# -eq 2 ] || { echo "raylib: expected 2 inputs, got $#" >&2; exit 1; }
SRC_RL=$1; SRC_STB=$2
case $HOST in linux|windows) ;; *) echo "raylib: no recipe for host '$HOST'" >&2; exit 1 ;; esac
SO=libraylib.so.6.2.0
ARCH=${TIKO_VENDOR_ARCH:-x86_64}
OUT=$HERE/bin/$HOST
[ "$ARCH" = x86_64 ] || OUT=$HERE/bin/$HOST-$ARCH

STAMP=$( { basename "$SRC_RL"; basename "$SRC_STB"; cat "$HERE"/../patches/*.patch; cat "$0" "$HERE/glibc234.h"; echo "$HOST"; [ "$ARCH" = x86_64 ] || echo "$ARCH"; } | sha256sum | cut -c1-16 )
WANT="$SO libraylib.a"; [ "$HOST" = windows ] && WANT="raylib.dll raylib_windows_x86_64.a"
have=1; for f in $WANT; do [ -f "$OUT/$f" ] || have=0; done
[ "$have" = 1 ] && [ "$(cat "$OUT/.stamp" 2>/dev/null)" = "$STAMP" ] && exit 0
D=$CACHE/raylib-shared-$HOST
[ "$ARCH" = x86_64 ] || D=$CACHE/raylib-shared-$HOST-$ARCH
cached=1; for f in $WANT; do [ -f "$D/$f" ] || cached=0; done
if [ "$(cat "$D/.stamp" 2>/dev/null)" = "$STAMP" ] && [ "$cached" = 1 ]; then
    mkdir -p "$OUT"; for f in $WANT; do cp -f "$D/$f" "$OUT/$f"; done; echo "$STAMP" > "$OUT/.stamp"; exit 0
fi

for t in patch $( [ "$HOST" = linux ] && echo make gcc || echo clang llvm-ar llvm-readobj ); do
    command -v $t >/dev/null || { echo "raylib: $t is not on PATH" >&2; exit 1; }
done
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
mkdir -p "$W/rl" "$W/stb" "$W/out" "$W/sout"
tar -xzf "$SRC_RL" -C "$W/rl"
SRC=$(find "$W/rl" -mindepth 2 -maxdepth 2 -type d -name src | head -1)
[ -f "$SRC/Makefile" ] || { echo "raylib: no src/Makefile in $(basename "$SRC_RL")" >&2; exit 1; }
LOG=$W/build.log; : > "$LOG"
fail() { echo "raylib: $1 failed" >&2; tail -20 "$LOG" >&2; exit 1; }

# THE TWO FIXES (above). -F0: no fuzz, since a hunk that moves can apply in the wrong place.
tar -xzf "$SRC_STB" -C "$W/stb"
VORBIS=$(find "$W/stb" -mindepth 2 -maxdepth 2 -name stb_vorbis.c)
grep -q '^// Ogg Vorbis audio decoder - v1\.25 ' "$VORBIS" || { echo "raylib: no stb_vorbis 1.25 in $(basename "$SRC_STB")" >&2; exit 1; }
[ -f "$SRC/external/stb_vorbis.c" ] || { echo "raylib: no src/external/stb_vorbis.c to replace" >&2; exit 1; }
cp -f "$VORBIS" "$SRC/external/stb_vorbis.c"
for p in "$HERE"/../patches/*.patch; do
    patch -p1 -F0 -d "$SRC/.." < "$p" >> "$LOG" 2>&1 || fail "$(basename "$p")"
done

if [ "$HOST" = windows ]; then
CF="-O2 -fno-strict-aliasing -DWIN32 -DNDEBUG -DPLATFORM_DESKTOP -DGRAPHICS_API_OPENGL_33
    -D_CRT_SECURE_NO_WARNINGS -D_CRT_SECURE_NO_DEPRECATE -D_CRT_NONSTDC_NO_DEPRECATE -I$SRC/external/glfw/include"
for n in rcore rshapes rtextures rtext rmodels raudio rglfw; do
    clang $CF -c "$SRC/$n.c" -o "$W/sout/$n.o" >> "$LOG" 2>&1 || fail "$n.c"
    clang $CF -DBUILD_LIBTYPE_SHARED -c "$SRC/$n.c" -o "$W/out/$n.o" >> "$LOG" 2>&1 || fail "$n.c (shared)"
done
cp -f "$SRC/raylib.dll.rc.data" "$W/out/version.o"
clang -shared -fuse-ld=lld -o "$W/out/raylib.dll" "$W"/out/*.o -lwinmm -lgdi32 -luser32 -lshell32 \
    >> "$LOG" 2>&1 || fail "raylib.dll"
llvm-ar rcs "$W/out/raylib_windows_x86_64.a" "$W"/sout/*.o >> "$LOG" 2>&1 || fail "the archive"
# SELF-CONTAINED, and exporting raylib.
if llvm-readobj --coff-imports "$W/out/raylib.dll" | grep -qi 'vcruntime\|api-ms-win-crt'; then
    echo "raylib: raylib.dll imports the C runtime -- not self-contained" >&2; exit 1
fi
llvm-readobj --coff-exports "$W/out/raylib.dll" > "$W/exports.txt"
for n in InitWindow Vector2Add rlPushMatrix LoadMusicStream; do
    grep -q "Name: $n\$" "$W/exports.txt" || { echo "raylib: raylib.dll does not export $n" >&2; exit 1; }
done
else
if ! make -C "$SRC" PLATFORM=PLATFORM_DESKTOP CC=gcc RAYLIB_LIBTYPE=SHARED \
        RAYLIB_RELEASE_PATH="$W/out" CUSTOM_CFLAGS="-include $HERE/glibc234.h" -B > "$LOG" 2>&1; then
    fail "make (shared)"
fi
[ -f "$W/out/$SO" ] && [ ! -L "$W/out/$SO" ] || { echo "raylib shared: make made no $SO" >&2; ls -l "$W/out" >&2; exit 1; }

# THE CHECKS the pin is for: no glibc symbol version newer than 2.34, and the soname a program
# records as NEEDED -- tiko copies the library beside a program under that name.
NEW=$(objdump -T "$W/out/$SO" | grep -o 'GLIBC_2\.[0-9]*' | sort -u | awk -F. '$2 > 34' | tr '\n' ' ')
[ -z "$NEW" ] || { echo "raylib shared: $SO needs $NEW-- glibc234.h must pin it" >&2; exit 1; }
objdump -p "$W/out/$SO" | grep -q 'SONAME *libraylib\.so\.620$' ||
    { echo "raylib shared: $SO's soname is not libraylib.so.620" >&2; exit 1; }

if ! make -C "$SRC" PLATFORM=PLATFORM_DESKTOP CC=gcc RAYLIB_LIBTYPE=STATIC \
        RAYLIB_RELEASE_PATH="$W/sout" -B >> "$LOG" 2>&1; then
    fail "make (static)"
fi
[ -f "$W/sout/libraylib.a" ] || { echo "raylib static: make made no libraylib.a" >&2; exit 1; }
if nm "$W/sout/libraylib.a" 2>/dev/null | grep -q __isoc23_; then
    echo "raylib static: libraylib.a needs glibc 2.38 (__isoc23_*): build it on an older one" >&2; exit 1
fi
cp -f "$W/sout/libraylib.a" "$W/out/libraylib.a"
fi
mkdir -p "$D" "$OUT"
for f in $WANT; do cp -f "$W/out/$f" "$D/$f"; cp -f "$W/out/$f" "$OUT/$f"; done
echo "$STAMP" > "$D/.stamp"; echo "$STAMP" > "$OUT/.stamp"
