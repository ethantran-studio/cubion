#!/usr/bin/env bash
# Kiem va cham tren ban lap rap: xuat phan giao cua che do CHECK va bao ket qua.
#   ./scripts/check-collision.sh -D 'CHECK="carriage"' -D xc=104 -D yb=317
# Moi -D la mot doi so rieng. Ket qua:
#   OK                      khong cham
#   HIT vol=0.000 bbox=...  chi cham mat (cho lap ghep, chap nhan duoc)
#   HIT vol>0 bbox=...      chong lan that, can xem lai (tru cac cho co chu y, xem AGENTS.md)
#   WARN: ...               OpenSCAD canh bao (thuong la bien chua dinh nghia), phai sua
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$(mktemp -t cubion-chk).stl"
trap 'rm -f "$OUT"' EXIT
LOG=$(cd "$ROOT/cad" && openscad --backend Manifold -o "$OUT" "$@" cubion_assembly.scad 2>&1)
if grep -q "WARNING" <<<"$LOG"; then echo "WARN: $(grep WARNING <<<"$LOG" | head -1)"; fi
if grep -qi "top level object is empty" <<<"$LOG"; then echo OK; exit 0; fi
if [ ! -s "$OUT" ]; then echo "LOI: khong xuat duoc STL"; grep -iE "error|warn" <<<"$LOG" | head; exit 1; fi
python3 "$ROOT/scripts/stl-volume.py" "$OUT" | sed -E 's/^[^:]+: vol=([0-9.]+) mm3 bbox=/HIT vol=\1 bbox=/'
