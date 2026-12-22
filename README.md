**English** | [Tiếng Việt](README.vi.md) | [中文](README.zh-CN.md) | [Русский](README.ru.md)

# Cubion XL

Cubion XL is an open-source CoreXY 3D printer with an automatic **4-tool changer**, designed from scratch in OpenSCAD. It has a 235 × 235 × 235 mm build volume, a 3030 aluminium extrusion frame, and printed parts in PETG that fit on a 255 mm printer. The goal is a low-cost multi-material machine built from common, cheap parts.

![Cubion XL assembly](docs/images/assembly-front-iso.png)

## Key features

- **4 independent tools**, each with an Orbiter 2.0 direct-drive extruder, an E3D V6 hotend, a 3010 fan and a BTT EBB36 CAN board, so each tool needs only one 4-wire cable.
- **Kinematic coupling plus servo lock**: three 6 mm steel balls on the carriage seat in three pairs of 3 mm pins on each tool. A DS3218 servo turns a cross pin onto two ramps to clamp the tool. No springs or magnets.
- **Docks in one row at the back**, inside the X travel, so the frame stays narrow.
- **Shared part-cooling**: one 5015 blower fixed on the X carriage, with a two-branch duct that blows on the nozzle from both sides.
- **Auto bed levelling**: three independent Z motors (`Z_TILT_ADJUST`) plus an LJ12A3 inductive probe for the bed mesh.
- **Klipper** on a BTT Octopus Pro and a Raspberry Pi 4, with CAN bus to the tools. The PSU and boards mount on the outside of the back panel.
- **Fully parametric**: every dimension lives in `cad/config.scad`, and collision checks run over the full travel range.

![Tool changer close-up](docs/images/toolchanger-closeup.png)

## Two versions

| | v1.7 (repository root) | v2 (`v2/`) |
|---|---|---|
| Linear motion | MGN12H rails: Y 2 × 400, X 1 × 300 on a 3030 beam, Z 3 × 350 | Smooth rods: X 2 × Ø10 × 370 (LM10LUU), Y 2 × Ø12 × 488 (LM12LUU), Z 3 × Ø12 × 330 (LM12LUU) |
| Service | Standard | Modular: the gantry, X carriage, bed and each Z unit come off as complete assemblies with 2.5 and 5 mm hex keys. Rods sit in split clamps, and threads use heat-set inserts |
| PETG (approx.) | 1.7–2.0 kg | 1.9–2.2 kg |

Both versions share the same nozzle position, docks, belt path and Klipper configuration. v2 is cheaper to source and easier to service, while v1.7 is stiffer.

![v2 X carriage on two Ø10 rods](v2/docs/images/x-rods-carriage.png)

## Specifications

| Item | Value |
|---|---|
| Build volume | 235 × 235 × 235 mm |
| Frame | 3030 extrusion, 460 × 550 × 565 mm |
| Overall size | ≈ 560 × 605 × 575 mm (spool holders on the right side, electronics on the back) |
| Kinematics | CoreXY, NEMA17 48 mm, GT2 6 mm belts on two levels |
| Z axis | 3 × NEMA17 with integrated T8 lead screws, 3-point bed |
| Bed | 245 × 245 × 8 cast aluminium, 220 V silicone heater through an SSR |
| Tools | 4 × (Orbiter 2.0 + V6 + EBB36 CAN) |
| Firmware | Klipper |
| Printed parts | PETG in black and green, all oriented for printing on a 255 × 255 mm bed |

## Repository layout

| Path | Contents |
|---|---|
| `cad/` | OpenSCAD model: `config.scad` (all dimensions), `parts/` (printed parts), `lib/` (helpers, purchased parts), `cubion_assembly.scad` (full assembly and collision checks) |
| `cad/stl/` | Ready-to-print STL files. A `_xN` suffix means print N copies |
| `docs/` | Design notes, BOM, Klipper config, print table, fasteners and assembly order (in Vietnamese) |
| `preview/` | Web 3D preview (three.js) with X/Y/Z sliders, an animated tool change, a print simulation and a per-part viewer |
| `scripts/` | Build, collision check, volume and STEP-to-STL scripts |
| `v2/` | The v2 smooth-rod version, with the same layout |

## Quick start

Requirements: OpenSCAD 2024 or newer (with the Manifold backend) and Python 3.

```bash
# Rebuild all STL files, images and preview models
./scripts/build-cad.sh

# Run every collision check
python3 scripts/check-assembly.py

# Open the 3D preview at http://127.0.0.1:8765/preview/
python3 -m http.server 8765 --bind 127.0.0.1
```

For v2, run the same commands from inside `v2/`.

![Printed parts](docs/images/parts-overview.png)

## Documentation

- [Design overview](docs/cubion-thiet-ke-tong-quan.md): decisions, dimensions, the tool-change sequence, electronics, Klipper and BOM.
- [CAD and printed parts](docs/cubion-cad-va-chi-tiet-in.md): CAD usage, print settings, fasteners, assembly order and what to measure on real parts.
- v2: [design overview](v2/docs/cubion-thiet-ke-tong-quan.md), [CAD and printed parts](v2/docs/cubion-cad-va-chi-tiet-in.md).

The detailed documentation is in Vietnamese.

## Status

This is a design project that has not been built or tested yet. Print and test the X carriage, one tool plate and one dock with the real parts before printing everything. The docs list the dimensions to check on real hardware.

## License

The Cubion design (OpenSCAD sources, printed parts, documentation, preview and scripts) is released under [CC BY-SA 4.0](LICENSE).

The third-party part models in `cad/stock/` and `v2/cad/stock/` keep their original licenses (see `SOURCES.txt` in those folders and [NOTICE](NOTICE)). The Orbiter 2.0 model is CC BY-NC-SA, for non-commercial use only.
