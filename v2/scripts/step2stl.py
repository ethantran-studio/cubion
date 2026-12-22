#!/usr/bin/env python3
"""Chuyen file STEP cua hang (linh kien mua san) sang STL de OpenSCAD import.

Chay bang moi truong co gmsh + manifold3d + numpy:
  python3 -m venv /tmp/stepenv && /tmp/stepenv/bin/pip install gmsh manifold3d numpy
  /tmp/stepenv/bin/python scripts/step2stl.py in.step out.stl [--size 1.5] [--exclude ten] [--simplify 0.05]

--size:     kich thuoc luoi (mm) - lon hon thi it tam giac hon (preview nhe hon).
--exclude:  bo cac khoi co ten (nhan STEP) chua chuoi nay, dung nhieu lan duoc
            (vi du bo dong co 36STH17 co san trong mockup Orbiter).
--simplify: dung sai gop dinh (mm) sau khi hop khoi, giam so tam giac.
Moi khoi (solid) duoc chia luoi rieng roi hop (union) bang manifold3d nen STL ra la luoi kin,
OpenSCAD (backend Manifold) dung duoc trong phep boolean va kiem va cham.
In ra bounding box (mm) de canh vi tri trong cad/lib/vendor.scad.
"""
import argparse
import struct

import gmsh
import numpy as np
import manifold3d as mf


def volume_mesh(dim, tag):
    """Tam giac mat bien cua 1 khoi (dinh dung chung theo node tag)."""
    tris = []
    for _, s in gmsh.model.getBoundary([(dim, tag)], oriented=True, recursive=False):
        types, _, nodes = gmsh.model.mesh.getElements(2, abs(s))
        for t, n in zip(types, nodes):
            if t != 2:
                continue
            f = np.asarray(n, dtype=np.int64).reshape(-1, 3)
            tris.append(f if s > 0 else f[:, ::-1])
    if not tris:
        return None
    f = np.vstack(tris)
    tags, coords, _ = gmsh.model.mesh.getNodes()
    pos = dict(zip(tags.tolist(), range(len(tags))))
    xyz = np.asarray(coords).reshape(-1, 3)
    used = np.unique(f)
    remap = {int(u): i for i, u in enumerate(used)}
    v = xyz[[pos[int(u)] for u in used]]
    fi = np.vectorize(remap.get)(f)
    return v.astype(np.float32), fi.astype(np.uint32)


def to_manifold(v, f):
    for faces in (f, f[:, ::-1].copy()):        # thu ca 2 chieu mat (mot so khoi STEP co huong nguoc)
        try:
            m = mf.Manifold(mf.Mesh(vert_properties=v, tri_verts=faces))
        except Exception:                      # luoi khoi khong kin (loi chia luoi) -> bo khoi nay
            return None
        if m.status() == mf.Error.NoError and not m.is_empty() and m.volume() > 0:
            return m
    return None


def write_stl(path, v, f):
    with open(path, "wb") as fh:
        fh.write(b"cubion step2stl".ljust(80, b" "))
        fh.write(struct.pack("<I", len(f)))
        for a, b, c in f:
            p0, p1, p2 = v[a], v[b], v[c]
            n = np.cross(p1 - p0, p2 - p0)
            ln = np.linalg.norm(n)
            n = n / ln if ln > 0 else n
            fh.write(struct.pack("<12fH", *n, *p0, *p1, *p2, 0))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("step")
    ap.add_argument("stl")
    ap.add_argument("--size", type=float, default=1.5, help="kich thuoc phan tu luoi lon nhat (mm)")
    ap.add_argument("--exclude", action="append", default=[], help="bo khoi co ten chua chuoi nay")
    ap.add_argument("--simplify", type=float, default=0.0, help="dung sai don gian hoa (mm), 0 = khong")
    ap.add_argument("--zmin", type=float, default=None, help="cat bo phan nam duoi z nay (vi du cot do EBB36)")
    a = ap.parse_args()

    gmsh.initialize()
    gmsh.option.setNumber("General.Terminal", 0)
    gmsh.option.setString("Geometry.OCCTargetUnit", "MM")
    gmsh.option.setNumber("Geometry.OCCImportLabels", 1)
    gmsh.model.occ.importShapes(a.step)
    gmsh.model.occ.synchronize()
    drop = [(3, t) for _, t in gmsh.model.getEntities(3)
            if any(x.lower() in gmsh.model.getEntityName(3, t).lower() for x in a.exclude)]
    if drop:
        gmsh.model.occ.remove(drop, recursive=True)
        gmsh.model.occ.synchronize()
    gmsh.option.setNumber("Mesh.MeshSizeMax", a.size)
    gmsh.option.setNumber("Mesh.MeshSizeMin", a.size * 0.2)
    gmsh.option.setNumber("Mesh.MeshSizeFromCurvature", 8)      # 8 phan tu / 2*pi tren mat cong
    gmsh.option.setNumber("Mesh.Algorithm", 6)
    gmsh.model.mesh.generate(2)

    parts, bad = [], 0
    for d, t in gmsh.model.getEntities(3):
        vm = volume_mesh(d, t)
        m = to_manifold(*vm) if vm else None
        if m is None:
            bad += 1
        else:
            parts.append(m)
    gmsh.finalize()
    if not parts:
        raise SystemExit("khong co khoi nao chia luoi kin duoc")
    u = mf.Manifold.batch_boolean(parts, mf.OpType.Add)
    if a.zmin is not None:
        lo, hi = u.bounding_box()[:3], u.bounding_box()[3:]
        box = mf.Manifold.cube([hi[0] - lo[0] + 2, hi[1] - lo[1] + 2, hi[2] - a.zmin + 1]).translate([lo[0] - 1, lo[1] - 1, a.zmin])
        u = u ^ box
    if a.simplify > 0:
        u = u.simplify(a.simplify)
    mesh = u.to_mesh()
    v = np.asarray(mesh.vert_properties)[:, :3]
    f = np.asarray(mesh.tri_verts)
    write_stl(a.stl, v, f)
    lo, hi = v.min(0), v.max(0)
    print(f"{a.stl}: bbox x[{lo[0]:.2f}, {hi[0]:.2f}] y[{lo[1]:.2f}, {hi[1]:.2f}] z[{lo[2]:.2f}, {hi[2]:.2f}]"
          f"  khoi {len(parts)} (bo {len(drop)}, loi {bad})  tam giac {len(f)}")


if __name__ == "__main__":
    main()
