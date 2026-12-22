#!/usr/bin/env python3
"""Kiem cac vi tri lam viec va lap ghep tu thong so CAD hien tai."""
import concurrent.futures
import itertools
import json
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def config():
    with tempfile.TemporaryDirectory() as tmp:
        out = Path(tmp) / 'cfg.echo'
        subprocess.run(['openscad', '--backend', 'Manifold', '-o', out,
                        '-D', 'GROUP="config"', ROOT / 'cad/cubion_assembly.scad'], check=True)
        return json.loads(next(line.split('CFG', 1)[1].rstrip('"')
                               for line in out.read_text().splitlines() if 'CFG{' in line))


def cases(c):
    x, y = c['BUILD0']
    dx, dy, _ = c['BUILD']
    front = y - c['NOZZLE_DY']
    safe, dock = (c[k] - c['YC_OFF'] for k in ('YC_SAFE', 'YD'))
    for xc, yb in itertools.product((x, x+dx), (front, front+dy)):
        yield 'carriage', dict(xc=xc, yb=yb)
    for xc in (c['XC_MIN'], c['XC_MAX']):
        yield 'carriage', dict(xc=xc, yb=safe)
    for i, xc in enumerate(c['TOOL_X']):
        for yb, tool in itertools.product((safe+38, dock-10, dock), (i, -1)):
            yield 'carriage', dict(xc=xc, yb=yb, TOOL=tool, LOCK=0 if tool < 0 else 90)
    for yb, xc in [(front, c['XC_MAX']), (dock, c['XC_MIN'])]:
        yield 'gantry', dict(yb=yb)
        yield 'belts', dict(yb=yb, xc=xc)
    yield 'joint', dict(yb=front)
    for z in (c['BED_MIN'], c['BED_MAX']):
        yield 'bed', dict(bed_top=z)
    yield 'bed_tool', dict(bed_top=c['BED_MAX'])
    for z in (c['BED_MIN'], c['BED_MAX']):
        yield 'rod_fit', dict(bed_top=z)
    for name in ('coupling beam joint_idlers front_idlers corner dock dock_tools endstop '
                 'accessories spools ptfe rear rear_parts trim tool_parts carriage_parts '
                 'cover_fit grille_fit menpo_fit x_cradle x_lift tool_fit duct_fit hub_fit spool_fit dock_bolts spool_bolts carriage_bolts').split():
        yield name, {}


def check(case):
    name, params = case
    args = [ROOT / 'scripts/check-collision.sh', '-D', f'CHECK="{name}"']
    for key, value in params.items():
        args.extend(['-D', f'{key}={value}'])
    result = subprocess.run(args, capture_output=True, text=True)
    out = result.stdout.strip()
    hit = re.fullmatch(r'HIT vol=([0-9.]+) bbox=.*', out)
    volume = float(hit[1]) if hit else 0 if out == 'OK' else float('inf')
    # Dung sai cho cac tiep xuc da biet, bao loi neu mat han tiep xuc.
    limits = {'coupling': (2, 2.6), 'bed_tool': (0.5, 1), 'tool_parts': (1, 2),
              'carriage_parts': (0, 0.2)}
    low, high = limits.get(name, (0, 0))
    if name == 'carriage' and params['xc'] == cfg['XC_MAX']:
        low, high = 7, 9
    ok = result.returncode == 0 and low <= volume <= high
    print('OK' if ok else 'FAIL', name, params, out, result.stderr.strip(), flush=True)
    return ok


if __name__ == '__main__':
    cfg = config()
    with concurrent.futures.ThreadPoolExecutor(3) as pool:
        results = list(pool.map(check, cases(cfg)))
    print(f'{sum(results)}/{len(results)}')
    raise SystemExit(int(not all(results)))
