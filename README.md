<div align="center">

# Cubion XL

**An open-source CoreXY 3D printer with an automatic 4-tool changer, built from cheap, common parts.**

[![License: CC BY-SA 4.0](https://img.shields.io/badge/license-CC%20BY--SA%204.0-29b34d?style=flat-square)](LICENSE)
[![OpenSCAD](https://img.shields.io/badge/CAD-OpenSCAD-f9d72c?style=flat-square)](https://openscad.org)
[![Klipper](https://img.shields.io/badge/firmware-Klipper-b12f36?style=flat-square)](https://www.klipper3d.org)
![Build volume](https://img.shields.io/badge/build-235%C2%B3%20mm-1f1f22?style=flat-square)
![Tools](https://img.shields.io/badge/tools-4-1f1f22?style=flat-square)
![Status](https://img.shields.io/badge/status-design%20%2F%20untested-f08c00?style=flat-square)

**English** · [Tiếng Việt](README.vi.md) · [中文](README.zh-CN.md) · [Русский](README.ru.md)

<img src="docs/images/readme/hero-v1.png" alt="Cubion XL" width="760">

</div>

## Highlights

<table>
<tr>
<td width="33%" valign="top">

**🔧 4 tools, one cable each**<br>
Every tool has an Orbiter 2.0 direct drive, an E3D V6 and a BTT EBB36 CAN board, so each one needs only a single 4-wire cable.

</td>
<td width="33%" valign="top">

**🔒 Kinematic coupling + servo lock**<br>
Three 6 mm balls seat in three pin pairs. A DS3218 servo turns a cross pin up two ramps to clamp the tool. No springs, no magnets.

</td>
<td width="33%" valign="top">

**📏 Compact frame**<br>
All 4 docks sit in one row at the back, inside the X travel. The 3030 frame is only 460 × 550 × 565 mm for a 235³ mm build volume.

</td>
</tr>
<tr>
<td valign="top">

**🌬️ Shared part cooling**<br>
One 5015 blower rides on the X carriage. A two-branch duct cools the nozzle from both sides, for every tool.

</td>
<td valign="top">

**⚖️ Self-levelling bed**<br>
Three independent Z motors (`Z_TILT_ADJUST`) and an LJ12A3 probe for the bed mesh. No levelling screws.

</td>
<td valign="top">

**🧩 Fully parametric**<br>
Every dimension lives in one file, `cad/config.scad`. More than 60 automated collision checks cover the full travel range.

</td>
</tr>
</table>

## Two versions

<table>
<tr>
<th width="50%">v1.7 · linear rails (repository root)</th>
<th width="50%">v2 · smooth rods (<code>v2/</code>)</th>
</tr>
<tr>
<td><img src="docs/images/readme/hero-v1.png" alt="v1.7"></td>
<td><img src="docs/images/readme/hero-v2.png" alt="v2"></td>
</tr>
<tr>
<td valign="top">

- MGN12H rails: Y 2 × 400, X 1 × 300 on a 3030 beam, Z 3 × 350
- Stiffest option
- ≈ 1.7–2.0 kg PETG

</td>
<td valign="top">

- Rods: X 2 × Ø10 × 370, Y 2 × Ø12 × 488, Z 3 × Ø12 × 330, with LM10LUU / LM12LUU bearings
- Modular: the gantry, X carriage, bed and each Z unit come off as one piece with 2.5 and 5 mm hex keys
- ≈ 1.9–2.2 kg PETG

</td>
</tr>
</table>

Both versions share the same nozzle position, docks, belt path and Klipper configuration.

## Gallery

<table>
<tr>
<td width="50%"><img src="docs/images/toolchanger-closeup.png" alt="Tool changer"><br><sub>Tool changer: X carriage with numbered tool cowls and the glowing logo</sub></td>
<td width="50%"><img src="v2/docs/images/x-rods-carriage.png" alt="v2 X carriage"><br><sub>v2 X carriage on two Ø10 rods</sub></td>
</tr>
<tr>
<td><img src="docs/images/assembly-back-iso.png" alt="Back view"><br><sub>Back: docks, electronics panel, spool holders</sub></td>
<td><img src="docs/images/parts-overview.png" alt="Printed parts"><br><sub>All printed parts in print orientation</sub></td>
</tr>
</table>

## Specifications

| | |
|---|---|
| **Build volume** | 235 × 235 × 235 mm |
| **Frame** | 3030 extrusion, 460 × 550 × 565 mm (≈ 560 × 605 × 575 mm overall) |
| **Kinematics** | CoreXY, NEMA17 48 mm, GT2 6 mm belts on two levels |
| **Z axis** | 3 × NEMA17 with integrated T8 lead screws, 3-point bed |
| **Bed** | 245 × 245 × 8 cast aluminium, 220 V silicone heater through an SSR |
| **Tools** | 4 × (Orbiter 2.0 + E3D V6 + 3010 fan + EBB36 CAN) |
| **Electronics** | BTT Octopus Pro, Raspberry Pi 4, Mean Well LRS-350-24, CAN bus |
| **Printed parts** | PETG in black and green, pre-oriented for a 255 × 255 mm bed |

## Quick start

> Requires **OpenSCAD 2024+** (Manifold backend) and **Python 3**. For v2, run the same commands inside `v2/`.

```bash
./scripts/build-cad.sh                            # rebuild STL files, images and preview models
python3 scripts/check-assembly.py                 # run all collision checks
python3 -m http.server 8765 --bind 127.0.0.1      # 3D preview at http://127.0.0.1:8765/preview/
```

Print-ready STL files are already in [`cad/stl/`](cad/stl) (v1.7) and [`v2/cad/stl/`](v2/cad/stl) (v2). A `_xN` suffix means print N copies.

The web preview has X/Y/Z sliders, an animated tool change, a G-code print simulation (4-colour, single colour, travel only, tool-change loop) and a viewer for every printed part.

<details>
<summary><b>Repository layout</b></summary>

| Path | Contents |
|---|---|
| `cad/config.scad` | Single source of truth for every dimension and simulation state |
| `cad/parts/` | Printed parts, one file per group, each with a print-orientation module |
| `cad/lib/` | Geometry helpers and purchased-part models |
| `cad/cubion_assembly.scad` | Full assembly, collision checks (`CHECK`) and preview export (`GROUP`) |
| `cad/stl/` | Generated print-ready STL files |
| `docs/` | Design notes, BOM, Klipper config, print table, fasteners, assembly order |
| `preview/` | three.js web preview |
| `scripts/` | Build, collision check, plastic volume, STEP-to-STL |
| `v2/` | The smooth-rod version, same layout |

</details>

## Documentation

| | v1.7 | v2 |
|---|---|---|
| Design overview: decisions, dimensions, tool-change sequence, Klipper, BOM | [Open](docs/cubion-thiet-ke-tong-quan.md) | [Open](v2/docs/cubion-thiet-ke-tong-quan.md) |
| CAD and printed parts: print settings, fasteners, assembly order, what to measure | [Open](docs/cubion-cad-va-chi-tiet-in.md) | [Open](v2/docs/cubion-cad-va-chi-tiet-in.md) |

The detailed documentation is written in Vietnamese.

> [!WARNING]
> Cubion XL is a design that has **not been built or tested yet**. Print the X carriage, one tool plate and one dock first, and test them with the real parts before printing everything. The docs list every dimension to check on real hardware.

## License

The Cubion design (OpenSCAD sources, printed parts, documentation, preview and scripts) is released under **[CC BY-SA 4.0](LICENSE)**.

Third-party part models in `cad/stock/` and `v2/cad/stock/` keep their original licenses: see `SOURCES.txt` in those folders and [NOTICE](NOTICE). The Orbiter 2.0 model is CC BY-NC-SA, for non-commercial use only.
