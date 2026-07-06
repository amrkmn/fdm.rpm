#!/usr/bin/env bash
set -euo pipefail

PKGNAME="freedownloadmanager"
URL="https://files2.freedownloadmanager.org/6/latest/freedownloadmanager.deb"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
BUILD_DIR="$SCRIPT_DIR/build"
STAGE_DIR="$BUILD_DIR/stage"
OUT_DIR="$SCRIPT_DIR/out"

rm -rf "$BUILD_DIR" "$OUT_DIR"
mkdir -p "$STAGE_DIR" "$OUT_DIR"

echo "==> Downloading official .deb"
curl -L --progress-bar -o "$BUILD_DIR/app.deb" "$URL"

echo "==> Extracting .deb"
cd "$BUILD_DIR"
ar x app.deb

echo "==> Locating archives"

DATA_TAR=$(find . -maxdepth 1 -name "data.tar.*" -type f | head -n 1 || true)
CONTROL_TAR=$(find . -maxdepth 1 -name "control.tar.*" -type f | head -n 1 || true)

if [ -z "$DATA_TAR" ]; then
  echo "ERROR: data.tar.* not found"
  exit 1
fi

if [ -z "$CONTROL_TAR" ]; then
  echo "ERROR: control.tar.* not found"
  exit 1
fi

echo "==> Extracting filesystem"
tar -xf "$DATA_TAR" -C "$STAGE_DIR"
tar -xf "$CONTROL_TAR" -C "$BUILD_DIR"

echo "==> Reading version"
VERSION=$(grep '^Version:' "$BUILD_DIR/control" | awk '{print $2}')
echo "==> Version: $VERSION"
export VERSION

echo "==> Installing desktop entry and icon"

install -Dm644 \
  "$SCRIPT_DIR/assets/freedownloadmanager.desktop" \
  "$STAGE_DIR/usr/share/applications/freedownloadmanager.desktop"

install -Dm644 \
  "$SCRIPT_DIR/assets/freedownloadmanager.png" \
  "$STAGE_DIR/usr/share/icons/hicolor/64x64/apps/freedownloadmanager.png"

echo "==> Checking staging"

find "$STAGE_DIR" -type f | sort > "$BUILD_DIR/files.txt"

if uniq -d "$BUILD_DIR/files.txt" | grep -q .; then
  echo "ERROR: duplicate files detected"
  uniq -d "$BUILD_DIR/files.txt"
  exit 1
fi

echo "==> Running nfpm"

(
  cd "$STAGE_DIR"
  nfpm package \
    --config "$SCRIPT_DIR/nfpm.yaml" \
    --packager rpm \
    --target "$OUT_DIR"
)

echo "==> Done"
echo "RPM output: $OUT_DIR"
