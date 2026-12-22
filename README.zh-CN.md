<div align="center">

# Cubion XL

**开源 CoreXY 3D 打印机，带 4 工具头自动换头系统，采用常见的低成本零件。**

[![License: CC BY-SA 4.0](https://img.shields.io/badge/license-CC%20BY--SA%204.0-29b34d?style=flat-square)](LICENSE)
[![OpenSCAD](https://img.shields.io/badge/CAD-OpenSCAD-f9d72c?style=flat-square)](https://openscad.org)
[![Klipper](https://img.shields.io/badge/firmware-Klipper-b12f36?style=flat-square)](https://www.klipper3d.org)
![Build volume](https://img.shields.io/badge/build-235%C2%B3%20mm-1f1f22?style=flat-square)
![Tools](https://img.shields.io/badge/tools-4-1f1f22?style=flat-square)
![Status](https://img.shields.io/badge/status-design%20%2F%20untested-f08c00?style=flat-square)

[English](README.md) · [Tiếng Việt](README.vi.md) · **中文** · [Русский](README.ru.md)

<img src="docs/images/readme/hero-v1.png" alt="Cubion XL" width="760">

</div>

## 亮点

<table>
<tr>
<td width="33%" valign="top">

**🔧 4 个工具头，各只需一根线**<br>
每个工具头配 Orbiter 2.0 近程挤出机、E3D V6 和 BTT EBB36 CAN 板，只需一根 4 芯线。

</td>
<td width="33%" valign="top">

**🔒 运动学定位 + 舵机锁紧**<br>
3 颗 6 mm 钢球落入 3 对销钉。DS3218 舵机转动横销爬上两个斜面，把工具头压紧。不用弹簧，也不用磁铁。

</td>
<td width="33%" valign="top">

**📏 机架紧凑**<br>
4 个停靠座在背面排成一排，位于 X 行程之内。235³ mm 成型尺寸只需 460 × 550 × 565 mm 的 3030 机架。

</td>
</tr>
<tr>
<td valign="top">

**🌬️ 共用模型冷却**<br>
一个 5015 鼓风机装在 X 滑车上，双路风道从两侧吹向喷嘴，所有工具头共用。

</td>
<td valign="top">

**⚖️ 自动调平**<br>
3 个独立 Z 电机（`Z_TILT_ADJUST`）加 LJ12A3 探头测量床面网格，无需手动调平螺丝。

</td>
<td valign="top">

**🧩 全参数化**<br>
所有尺寸集中在 `cad/config.scad` 一个文件中。60 多项自动碰撞检查覆盖全部行程。

</td>
</tr>
</table>

## 两个版本

<table>
<tr>
<th width="50%">v1.7 · 直线导轨（仓库根目录）</th>
<th width="50%">v2 · 光轴（<code>v2/</code>）</th>
</tr>
<tr>
<td><img src="docs/images/readme/hero-v1.png" alt="v1.7"></td>
<td><img src="docs/images/readme/hero-v2.png" alt="v2"></td>
</tr>
<tr>
<td valign="top">

- MGN12H 导轨：Y 2 × 400，X 1 × 300（装在 3030 横梁上），Z 3 × 350
- 刚性最好
- PETG 约 1.7–2.0 kg

</td>
<td valign="top">

- 光轴：X 2 × Ø10 × 370，Y 2 × Ø12 × 488，Z 3 × Ø12 × 330，配 LM10LUU / LM12LUU 直线轴承
- 模块化：龙门、X 滑车、热床和每个 Z 模块都能用 2.5 和 5 mm 内六角扳手整体拆下
- PETG 约 1.9–2.2 kg

</td>
</tr>
</table>

两个版本的喷嘴位置、停靠座、皮带路径和 Klipper 配置都相同。

## 图集

<table>
<tr>
<td width="50%"><img src="docs/images/toolchanger-closeup.png" alt="换头机构"><br><sub>换头机构：X 滑车、带编号的工具头外罩和发光 Logo</sub></td>
<td width="50%"><img src="v2/docs/images/x-rods-carriage.png" alt="v2 X 滑车"><br><sub>v2 的 X 滑车装在两根 Ø10 光轴上</sub></td>
</tr>
<tr>
<td><img src="docs/images/assembly-back-iso.png" alt="背面"><br><sub>背面：停靠座、电子面板、料架</sub></td>
<td><img src="docs/images/parts-overview.png" alt="打印件"><br><sub>全部打印件（按打印方向摆放）</sub></td>
</tr>
</table>

## 规格

| | |
|---|---|
| **成型尺寸** | 235 × 235 × 235 mm |
| **框架** | 3030 铝型材，460 × 550 × 565 mm（整机约 560 × 605 × 575 mm） |
| **运动结构** | CoreXY，NEMA17 48 mm，GT2 6 mm 皮带双层布置 |
| **Z 轴** | 3 × 一体式 T8 丝杆 NEMA17，三点支撑热床 |
| **热床** | 245 × 245 × 8 铸铝板，220 V 硅胶加热垫经 SSR 控制 |
| **工具头** | 4 ×（Orbiter 2.0 + E3D V6 + 3010 风扇 + EBB36 CAN） |
| **电子** | BTT Octopus Pro、树莓派 4、明纬 LRS-350-24、CAN 总线 |
| **打印件** | 黑色和绿色 PETG，已摆好打印方向，适合 255 × 255 mm 平台 |

## 快速开始

> 需要 **OpenSCAD 2024+**（Manifold 后端）和 **Python 3**。v2 版本请在 `v2/` 目录下运行同样的命令。

```bash
./scripts/build-cad.sh                            # 重新生成 STL、图片和预览模型
python3 scripts/check-assembly.py                 # 运行全部碰撞检查
python3 -m http.server 8765 --bind 127.0.0.1      # 3D 预览：http://127.0.0.1:8765/preview/
```

可直接打印的 STL 位于 [`cad/stl/`](cad/stl)（v1.7）和 [`v2/cad/stl/`](v2/cad/stl)（v2）。后缀 `_xN` 表示需打印 N 个。

网页预览包含 X/Y/Z 滑块、换头动画、基于 G-code 的打印模拟（四色、单色、空跑、连续换头）以及每个打印件的查看器。

<details>
<summary><b>仓库结构</b></summary>

| 路径 | 内容 |
|---|---|
| `cad/config.scad` | 所有尺寸和模拟状态的唯一来源 |
| `cad/parts/` | 打印件，每组一个文件，带打印方向模块 |
| `cad/lib/` | 几何工具函数和外购件模型 |
| `cad/cubion_assembly.scad` | 整机装配、碰撞检查（`CHECK`）和预览导出（`GROUP`） |
| `cad/stl/` | 自动生成的可打印 STL |
| `docs/` | 设计说明、BOM、Klipper 配置、打印件表、紧固件、装配顺序 |
| `preview/` | three.js 网页预览 |
| `scripts/` | 构建、碰撞检查、耗材体积计算、STEP 转 STL |
| `v2/` | 光轴版，目录结构相同 |

</details>

## 文档

| | v1.7 | v2 |
|---|---|---|
| 设计总览：设计决策、尺寸、换头流程、Klipper、BOM | [打开](docs/cubion-thiet-ke-tong-quan.md) | [打开](v2/docs/cubion-thiet-ke-tong-quan.md) |
| CAD 与打印件：打印设置、紧固件、装配顺序、需实测的尺寸 | [打开](docs/cubion-cad-va-chi-tiet-in.md) | [打开](v2/docs/cubion-cad-va-chi-tiet-in.md) |

详细文档为越南语。

> [!WARNING]
> Cubion XL 目前只是设计，**尚未实际组装和测试**。请先打印 X 滑车、一个工具头底板和一个停靠座，用真实零件测试后再打印全部零件。文档中列出了所有需要按实物核对的尺寸。

## 许可证

Cubion 设计（OpenSCAD 源码、打印件、文档、预览和脚本）以 **[CC BY-SA 4.0](LICENSE)** 发布。

`cad/stock/` 和 `v2/cad/stock/` 中的第三方零件模型保留其原始许可证：见这些目录中的 `SOURCES.txt` 以及 [NOTICE](NOTICE)。Orbiter 2.0 模型为 CC BY-NC-SA，仅限非商业用途。
