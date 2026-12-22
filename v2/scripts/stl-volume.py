#!/usr/bin/env python3
"""In the tich (mm3) va bounding box cua file STL (ascii hoac binary).

  python3 scripts/stl-volume.py file.stl [file2.stl ...]
Dung cho kiem va cham (the tich phan giao) va tinh nhua cho chi tiet in.
"""
import re
import struct
import sys


def read_tris(path):
    d = open(path, "rb").read()
    if d[:5] == b"solid" and b"facet" in d[:300]:
        v = [tuple(map(float, m)) for m in re.findall(rb"vertex\s+(\S+)\s+(\S+)\s+(\S+)", d)]
        return [v[i:i + 3] for i in range(0, len(v), 3)]
    n = struct.unpack("<I", d[80:84])[0]
    out = []
    for i in range(n):
        f = struct.unpack("<12f", d[84 + i * 50:84 + i * 50 + 48])
        out.append([f[3:6], f[6:9], f[9:12]])
    return out


def stats(path):
    tris = read_tris(path)
    if not tris:
        return 0.0, None, None
    vol = sum((a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0])
               + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6 for a, b, c in tris)
    pts = [p for t in tris for p in t]
    mn = [round(min(p[i] for p in pts), 2) for i in range(3)]
    mx = [round(max(p[i] for p in pts), 2) for i in range(3)]
    return abs(vol), mn, mx


if __name__ == "__main__":
    for f in sys.argv[1:]:
        vol, mn, mx = stats(f)
        print(f"{f}: vol={vol:.3f} mm3 bbox={mn}..{mx}")
