#!/usr/bin/env bash
# Regenerate every derived app icon from assets/app-icon/motioncraft.svg and
# assets/app-icon/motioncraft-nightly.svg (512-unit full-bleed tiles with rx=112).
# motioncraft-small.svg is a copy of motioncraft.svg, used for the scalable Linux icon.
#
# Needs: resvg (brew install resvg / cargo install resvg). On macOS, iconutil also writes the
# .icns. The outputs are committed, so builds and packaging never need these tools.
#
#   packaging/icons.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$ROOT/assets/app-icon"
SVG="$DIR/motioncraft.svg"
APP_ID="app.motioncraft.editor"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v resvg >/dev/null || { echo "error: resvg not found (brew install resvg)" >&2; exit 1; }

# macOS icons follow Apple's grid: the tile body is 824 of 1024 px with a transparent margin, so
# the Dock shows it at the same size as other apps. 512 * 1024 / 824 = 636.27 units, margin 62.14.
MAC="$TMP/mac.svg"
sed 's/viewBox="0 0 512 512"/viewBox="-62.14 -62.14 636.27 636.27"/' "$SVG" >"$MAC"
grep -q 'viewBox="-62.14' "$MAC" || { echo "error: unexpected viewBox in $SVG" >&2; exit 1; }

render() { local input="$1" size="$2" output="$3"; resvg -w "$size" -h "$size" "$input" "$output" </dev/null; }
mac_svg() { sed 's/viewBox="0 0 512 512"/viewBox="-62.14 -62.14 636.27 636.27"/' "$1" >"$2"; }

render "$SVG" 1024 "$DIR/motioncraft-1024.png"
# Runtime window/Dock icon on macOS (apps/motioncraft/src/main.rs embeds it).
render "$MAC" 512 "$DIR/motioncraft-macos-512.png"

# Linux hicolor theme. Windows and Linux use the full-bleed tile.
for s in 16 24 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${s}x${s}/apps"
  render "$SVG" "$s" "$DIR/hicolor/${s}x${s}/apps/$APP_ID.png"
done
mkdir -p "$DIR/hicolor/scalable/apps"
cp "$DIR/motioncraft-small.svg" "$DIR/hicolor/scalable/apps/$APP_ID.svg"

# Web app favicon and loading image.
render "$SVG" 128 "$ROOT/apps/motioncraft-web/web/favicon.png"

# Windows .ico and macOS .icns, for one artwork.
ico() { local svg="$1" out="$2" pngs=(); for s in 16 20 24 32 40 48 64 128 256; do
    render "$svg" "$s" "$TMP/ico-$s.png"; pngs+=("$TMP/ico-$s.png"); done
  (cd "$ROOT" && cargo run -q -p xtask -- ico "$out" "${pngs[@]}"); }
icns() { local mac="$1" out="$2" set="$TMP/icon.iconset"
  if ! command -v iconutil >/dev/null; then echo "warning: iconutil not found (macOS only); $out not regenerated" >&2; return; fi
  rm -rf "$set"; mkdir -p "$set"
  for s in 16 32 128 256 512; do
    render "$mac" "$s" "$set/icon_${s}x${s}.png"
    render "$mac" $((s * 2)) "$set/icon_${s}x${s}@2x.png"
  done
  iconutil -c icns -o "$out" "$set"; }

ico "$SVG" "$DIR/motioncraft.ico"
icns "$MAC" "$DIR/motioncraft.icns"

# Nightly channel: the same mark on a violet field.
NSVG="$DIR/motioncraft-nightly.svg"
NMAC="$TMP/nightly-mac.svg"
mac_svg "$NSVG" "$NMAC"
render "$NSVG" 256 "$DIR/motioncraft-nightly.png"
render "$NSVG" 1024 "$DIR/motioncraft-nightly-1024.png"
render "$NMAC" 512 "$DIR/motioncraft-nightly-macos-512.png"
ico "$NSVG" "$DIR/motioncraft-nightly.ico"
icns "$NMAC" "$DIR/motioncraft-nightly.icns"
echo "icons written to $DIR"
