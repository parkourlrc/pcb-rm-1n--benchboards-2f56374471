#!/usr/bin/env bash
# Package every board into its own zip under dist/.
#   - external/*  : vendored gerber-only sets, zipped as-is (SOURCE.md excluded)
#   - build/*     : KiCad projects re-exported by export-kicad.sh
# Runs on the host runner (needs `zip`).
set -euo pipefail

ROOT="$PWD"
DIST="$ROOT/dist"
mkdir -p "$DIST"
rm -f "$DIST"/*.zip "$DIST"/SHA256SUMS

pack() {
  local src="$1" name="$2" ; shift 2
  ( cd "$src" && zip -q -r -X "$DIST/${name}.zip" . "$@" )
  echo "packaged ${src} -> dist/${name}.zip"
}

for d in external/*/; do
  [ -d "$d" ] || continue
  pack "$d" "$(basename "$d")" -x 'SOURCE.md'
done

for d in build/*/; do
  [ -d "$d" ] || continue
  pack "$d" "$(basename "$d")"
done

if ! ls "$DIST"/*.zip >/dev/null 2>&1; then
  echo "No zips produced — nothing to release." >&2
  exit 1
fi

( cd "$DIST" && sha256sum *.zip > SHA256SUMS )
echo "--- dist/ ---"
ls -la "$DIST"
