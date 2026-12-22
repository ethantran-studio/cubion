[English](README.md) | [Tiếng Việt](README.vi.md) | **中文** | [Русский](README.ru.md)

# Cubion XL

Cubion XL 是一台开源 CoreXY 3D 打印机，带有**自动换头系统（4 个工具头）**，完全用 OpenSCAD 从零设计。成型尺寸为 235 × 235 × 235 mm，采用 3030 铝型材框架，打印件使用 PETG，可在 255 mm 的打印机上打印。目标是用常见、低成本的零件做出一台多材料打印机。

![Cubion XL 整机](docs/images/assembly-front-iso.png)

## 主要特点

- **4 个独立工具头**：每个工具头配 Orbiter 2.0 近程挤出机、E3D V6 热端、3010 风扇和 BTT EBB36 CAN 板，只需一根 4 芯线。
- **运动学定位 + 舵机锁紧**：X 滑车上的 3 颗 6 mm 钢球落入工具头上的 3 对 3 mm 销钉。DS3218 舵机转动横销爬上两个斜面，把工具头压紧。不用弹簧，也不用磁铁。
- **停靠座在背面排成一排**，位于 X 行程之内，机架无需加宽。
- **共用模型冷却**：一个 5015 鼓风机固定在 X 滑车上，双路风道从两侧吹向喷嘴。
- **自动调平**：3 个独立 Z 电机（`Z_TILT_ADJUST`），加 LJ12A3 电感探头测量床面网格。
- **Klipper**：运行在 BTT Octopus Pro 和树莓派 4 上，通过 CAN 总线连接工具头。电源和主板装在背板外侧。
- **全参数化**：所有尺寸都在 `cad/config.scad` 中，并在全行程范围内做碰撞检查。

![换头机构特写](docs/images/toolchanger-closeup.png)

## 两个版本

| | v1.7（仓库根目录） | v2（`v2/`） |
|---|---|---|
| 导向 | MGN12H 导轨：Y 2 × 400，X 1 × 300（装在 3030 横梁上），Z 3 × 350 | 光轴：X 2 × Ø10 × 370（LM10LUU），Y 2 × Ø12 × 488（LM12LUU），Z 3 × Ø12 × 330（LM12LUU） |
| 维护 | 常规 | 模块化：龙门、X 滑车、热床和每个 Z 模块都能用 2.5 和 5 mm 内六角扳手整体拆下。光轴用开口夹紧，螺纹使用热熔螺母 |
| PETG（约） | 1.7–2.0 kg | 1.9–2.2 kg |

两个版本的喷嘴位置、停靠座、皮带路径和 Klipper 配置都相同。v2 成本更低、更易维护，v1.7 刚性更好。

![v2 X 滑车装在两根 Ø10 光轴上](v2/docs/images/x-rods-carriage.png)

## 规格

| 项目 | 数值 |
|---|---|
| 成型尺寸 | 235 × 235 × 235 mm |
| 框架 | 3030 铝型材，460 × 550 × 565 mm |
| 整机尺寸 | ≈ 560 × 605 × 575 mm（料架在右侧，电子件在背面） |
| 运动结构 | CoreXY，NEMA17 48 mm，GT2 6 mm 皮带双层布置 |
| Z 轴 | 3 × 一体式 T8 丝杆 NEMA17，三点支撑热床 |
| 热床 | 245 × 245 × 8 铸铝板，220 V 硅胶加热垫经 SSR 控制 |
| 工具头 | 4 ×（Orbiter 2.0 + V6 + EBB36 CAN） |
| 固件 | Klipper |
| 打印件 | 黑色和绿色 PETG，已摆好打印方向，适合 255 × 255 mm 打印平台 |

## 仓库结构

| 路径 | 内容 |
|---|---|
| `cad/` | OpenSCAD 模型：`config.scad`（全部尺寸）、`parts/`（打印件）、`lib/`（工具函数、外购件）、`cubion_assembly.scad`（整机装配和碰撞检查） |
| `cad/stl/` | 可直接打印的 STL。后缀 `_xN` 表示需打印 N 个 |
| `docs/` | 设计说明、BOM、Klipper 配置、打印件表、紧固件和装配顺序（越南语） |
| `preview/` | 网页 3D 预览（three.js）：X/Y/Z 滑块、换头动画、打印模拟、单个零件查看 |
| `scripts/` | 构建、碰撞检查、体积计算、STEP 转 STL 脚本 |
| `v2/` | 光轴版 v2，目录结构相同 |

## 快速开始

需要 OpenSCAD 2024 或更新版本（Manifold 后端）以及 Python 3。

```bash
# 重新生成全部 STL、图片和预览模型
./scripts/build-cad.sh

# 运行全部碰撞检查
python3 scripts/check-assembly.py

# 在 http://127.0.0.1:8765/preview/ 打开 3D 预览
python3 -m http.server 8765 --bind 127.0.0.1
```

v2 版本请在 `v2/` 目录下运行同样的命令。

![打印件一览](docs/images/parts-overview.png)

## 文档

- [设计总览](docs/cubion-thiet-ke-tong-quan.md)：设计决策、尺寸、换头流程、电子、Klipper 和 BOM。
- [CAD 与打印件](docs/cubion-cad-va-chi-tiet-in.md)：CAD 用法、打印设置、紧固件、装配顺序，以及需要对照实物测量的尺寸。
- v2：[设计总览](v2/docs/cubion-thiet-ke-tong-quan.md)，[CAD 与打印件](v2/docs/cubion-cad-va-chi-tiet-in.md)。

详细文档为越南语。

## 项目状态

这是一个设计项目，尚未实际组装和测试。建议先用真实零件打印并测试 X 滑车、一个工具头底板和一个停靠座，再打印全部零件。文档中列出了需要按实物核对的尺寸。

## 许可证

Cubion 设计（OpenSCAD 源码、打印件、文档、预览和脚本）以 [CC BY-SA 4.0](LICENSE) 发布。

`cad/stock/` 和 `v2/cad/stock/` 中的第三方零件模型保留其原始许可证（见这些目录中的 `SOURCES.txt` 以及 [NOTICE](NOTICE)）。Orbiter 2.0 模型为 CC BY-NC-SA，仅限非商业用途。
