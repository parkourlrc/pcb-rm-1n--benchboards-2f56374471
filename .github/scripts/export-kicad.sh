#!/usr/bin/env bash
# Re-export a full fabrication package for every KiCad project under KiCad/*.
# Runs inside the official KiCad container (provides `kicad-cli`).
# Outputs loose files into build/<board>/ ; zipping + release happen on the host.
set -euo pipefail

OUT_ROOT="${1:-build}"

shopt -s nullglob
found=0
for pcb in KiCad/*/*.kicad_pcb; do
  found=1
  dir="$(dirname "$pcb")"
  base="$(basename "$pcb" .kicad_pcb)"
  sch="$dir/$base.kicad_sch"
  out="$OUT_ROOT/$base"
  mkdir -p "$out"
  echo "==> $base"

  echo "  gerbers"
  kicad-cli pcb export gerbers --output "$out/" "$pcb"

  echo "  drill"
  kicad-cli pcb export drill --output "$out/" "$pcb"

  echo "  pick-and-place (pos)"
  kicad-cli pcb export pos --output "$out/$base-pos.csv" \
    --format csv --units mm --side both "$pcb" || \
    echo "  (pos export skipped)"

  if [ -f "$sch" ]; then
    echo "  bom"
    kicad-cli sch export bom --output "$out/$base-bom.csv" "$sch" || \
      echo "  (bom export skipped)"
    echo "  netlist"
    kicad-cli sch export netlist --output "$out/$base.net" "$sch" || \
      echo "  (netlist export skipped)"
  else
    echo "  (no schematic found at $sch — skipping bom/netlist)"
  fi
done

if [ "$found" -eq 0 ]; then
  echo "No KiCad projects found under KiCad/*." >&2
fi
