#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <input.svg> [output.png]" >&2
  exit 1
fi

SVG_PATH="$1"
PNG_PATH="${2:-${SVG_PATH%.svg}.preview.png}"

if [[ ! -f "$SVG_PATH" ]]; then
  echo "ERROR: File not found: $SVG_PATH" >&2
  exit 1
fi

# 1. Validate XML well-formedness
if command -v xmllint >/dev/null 2>&1; then
  xmllint --noout "$SVG_PATH"
elif command -v python3 >/dev/null 2>&1; then
  python3 -c "import sys, xml.etree.ElementTree as ET; ET.parse(sys.argv[1])" "$SVG_PATH"
else
  echo "WARN: Neither xmllint nor python3 found; skipping XML validation." >&2
fi
echo "[OK] XML syntax valid: $SVG_PATH"

# 2. Static lint for cross-renderer fragile SVG patterns
WARN_COUNT=0
if grep -qE '<marker\b|marker-end=' "$SVG_PATH"; then
  echo "[WARN] Found <marker> / marker-end — replace with explicit <polygon> arrowheads for cross-renderer fidelity." >&2
  WARN_COUNT=$((WARN_COUNT + 1))
fi
if grep -qE '<polyline\b' "$SVG_PATH"; then
  echo "[WARN] Found <polyline> — split into explicit <line> segments to avoid parser bugs." >&2
  WARN_COUNT=$((WARN_COUNT + 1))
fi
if grep -qE 'rotate\(' "$SVG_PATH"; then
  echo "[WARN] Found rotate(...) transform — prefer vertical <tspan> stacking for CJK side labels." >&2
  WARN_COUNT=$((WARN_COUNT + 1))
fi
if grep -qE '<tspan[^>]*font-weight=' "$SVG_PATH"; then
  echo "[WARN] Found inline <tspan font-weight=...> — may cause text overlap in MSVG rasterizers." >&2
  WARN_COUNT=$((WARN_COUNT + 1))
fi
if ! head -n 5 "$SVG_PATH" | grep -q 'font-family='; then
  echo "[WARN] Missing font-family attribute on root <svg> element — CJK glyphs may render as tofu in some renderers." >&2
  WARN_COUNT=$((WARN_COUNT + 1))
fi
if [[ $WARN_COUNT -eq 0 ]]; then
  echo "[OK] Cross-renderer lint passed (0 warnings)"
fi

# 3. Rasterize PNG preview for visual inspection
mkdir -p "$(dirname "$PNG_PATH")"
if command -v rsvg-convert >/dev/null 2>&1; then
  rsvg-convert -z 2 -b white -o "$PNG_PATH" "$SVG_PATH"
  echo "[OK] Rendered PNG with rsvg-convert: $PNG_PATH"
elif [[ -x "/opt/homebrew/bin/magick" ]]; then
  /opt/homebrew/bin/magick -background white -density 144 "$SVG_PATH" "$PNG_PATH"
  echo "[OK] Rendered PNG with ImageMagick: $PNG_PATH"
elif command -v magick >/dev/null 2>&1; then
  magick -background white -density 144 "$SVG_PATH" "$PNG_PATH"
  echo "[OK] Rendered PNG with ImageMagick: $PNG_PATH"
elif command -v qlmanage >/dev/null 2>&1; then
  OUT_DIR="$(dirname "$PNG_PATH")"
  qlmanage -t -s 1600 -o "$OUT_DIR" "$SVG_PATH" >/dev/null 2>&1
  GENERATED="$OUT_DIR/$(basename "$SVG_PATH").png"
  if [[ -f "$GENERATED" && "$GENERATED" != "$PNG_PATH" ]]; then
    mv "$GENERATED" "$PNG_PATH"
  fi
  echo "[OK] Rendered PNG with qlmanage: $PNG_PATH"
else
  echo "[WARN] No SVG rasterizer (rsvg-convert / magick / qlmanage) found; skipping PNG render." >&2
fi
