#!/usr/bin/env bash
set -euo pipefail

BIN_PATH="${1:?Usage: create-dmg.sh <binary-path> <version> <arch-label>}"
VERSION="${2:-1.2.0}"
ARCH_LABEL="${3:-arm64}"

if [[ ! -f "$BIN_PATH" ]]; then
  echo "ERROR: Binary not found at $BIN_PATH" >&2
  exit 1
fi

OUT_DIR="dist"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

mkdir -p "$OUT_DIR"

APP_DIR="${WORK_DIR}/dmg_stage/OnRustGram.app"
mkdir -p "${APP_DIR}/Contents/MacOS" "${APP_DIR}/Contents/Resources"

# Copy executable and LICENSE
install -m 0755 "$BIN_PATH" "${APP_DIR}/Contents/MacOS/OnRustGram"
install -m 0644 LICENSE "${APP_DIR}/Contents/Resources/LICENSE"

# Render Info.plist with version
sed "s/__VERSION__/${VERSION}/g" packaging/macos/Info.plist > "${APP_DIR}/Contents/Info.plist"

# Build macOS AppIcon.icns from 256x256 PNG via sips + iconutil
ICONSET="${WORK_DIR}/AppIcon.iconset"
mkdir -p "$ICONSET"
SRC_PNG="assets/onrustgram.png"
for sz in 16 32 128 256; do
  sips -z "$sz" "$sz" "$SRC_PNG" --out "${ICONSET}/icon_${sz}x${sz}.png" >/dev/null
  sz2=$((sz * 2))
  if [[ "$sz2" -le 512 ]]; then
    sips -z "$sz2" "$sz2" "$SRC_PNG" --out "${ICONSET}/icon_${sz}x${sz}@2x.png" >/dev/null
  fi
done
iconutil -c icns "$ICONSET" -o "${APP_DIR}/Contents/Resources/AppIcon.icns"

# Ad-hoc sign the app bundle (required for Apple Silicon arm64 execution)
codesign --force --deep --sign - "$APP_DIR"

# Add /Applications symlink so users can drag & drop cleanly
ln -s /Applications "${WORK_DIR}/dmg_stage/Applications"

DMG_OUT="${OUT_DIR}/OnRustGram-${VERSION}-macos-${ARCH_LABEL}.dmg"
rm -f "$DMG_OUT"
hdiutil create \
  -volname "OnRustGram ${VERSION}" \
  -srcfolder "${WORK_DIR}/dmg_stage" \
  -ov \
  -format UDZO \
  "$DMG_OUT"

echo "Created macOS disk image: $DMG_OUT"
