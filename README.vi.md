<div align="center">

# Cubion XL

**Máy in 3D CoreXY mã nguồn mở có bộ đổi đầu in tự động 4 tool, dùng linh kiện phổ thông, giá rẻ.**

[![License: CC BY-SA 4.0](https://img.shields.io/badge/license-CC%20BY--SA%204.0-29b34d?style=flat-square)](LICENSE)
[![OpenSCAD](https://img.shields.io/badge/CAD-OpenSCAD-f9d72c?style=flat-square)](https://openscad.org)
[![Klipper](https://img.shields.io/badge/firmware-Klipper-b12f36?style=flat-square)](https://www.klipper3d.org)
![Build volume](https://img.shields.io/badge/build-235%C2%B3%20mm-1f1f22?style=flat-square)
![Tools](https://img.shields.io/badge/tools-4-1f1f22?style=flat-square)
![Status](https://img.shields.io/badge/status-design%20%2F%20untested-f08c00?style=flat-square)

[English](README.md) · **Tiếng Việt** · [中文](README.zh-CN.md) · [Русский](README.ru.md)

<img src="docs/images/readme/hero-v1.png" alt="Cubion XL" width="760">

</div>

## Điểm nổi bật

<table>
<tr>
<td width="33%" valign="top">

**🔧 4 tool, mỗi tool 1 dây**<br>
Mỗi tool có bộ đùn trực tiếp Orbiter 2.0, hotend E3D V6 và board CAN BTT EBB36, nên chỉ cần một dây 4 lõi.

</td>
<td width="33%" valign="top">

**🔒 Khớp động học + khóa servo**<br>
Ba bi thép 6 mm tựa vào ba cặp chốt. Servo DS3218 xoay chốt ngang leo lên hai dốc để ép chặt tool, không cần lò xo hay nam châm.

</td>
<td width="33%" valign="top">

**📏 Khung gọn**<br>
Bốn dock xếp một hàng ở mặt sau, nằm trong hành trình X. Khung 3030 chỉ 460 × 550 × 565 mm cho vùng in 235³ mm.

</td>
</tr>
<tr>
<td valign="top">

**🌬️ Làm mát mẫu dùng chung**<br>
Một quạt 5015 gắn trên xe X, ống gió hai nhánh thổi vào béc từ hai bên, dùng chung cho mọi tool.

</td>
<td valign="top">

**⚖️ Tự cân bàn**<br>
Ba động cơ Z độc lập (`Z_TILT_ADJUST`) và cảm biến LJ12A3 đo lưới bàn. Không có vít cân tay.

</td>
<td valign="top">

**🧩 Tham số hóa hoàn toàn**<br>
Mọi kích thước nằm trong một file `cad/config.scad`. Hơn 60 bước kiểm va chạm tự động phủ toàn bộ hành trình.

</td>
</tr>
</table>

## Hai phiên bản

<table>
<tr>
<th width="50%">v1.7 · ray trượt (thư mục gốc)</th>
<th width="50%">v2 · ti trượt (<code>v2/</code>)</th>
</tr>
<tr>
<td><img src="docs/images/readme/hero-v1.png" alt="v1.7"></td>
<td><img src="docs/images/readme/hero-v2.png" alt="v2"></td>
</tr>
<tr>
<td valign="top">

- Ray MGN12H: Y 2 × 400, X 1 × 300 trên thanh 3030, Z 3 × 350
- Cứng vững nhất
- ≈ 1,7–2,0 kg PETG

</td>
<td valign="top">

- Ti trượt: X 2 × φ10 × 370, Y 2 × φ12 × 488, Z 3 × φ12 × 330, vòng bi LM10LUU / LM12LUU
- Theo mô-đun: gantry, xe X, bàn và từng cụm Z tháo nguyên khối bằng lục giác 2,5 và 5
- ≈ 1,9–2,2 kg PETG

</td>
</tr>
</table>

Hai bản dùng chung vị trí béc, dock, đường curoa và cấu hình Klipper.

## Hình ảnh

<table>
<tr>
<td width="50%"><img src="docs/images/toolchanger-closeup.png" alt="Cụm đổi tool"><br><sub>Cụm đổi tool: xe X, ốp tool có số và logo phát sáng</sub></td>
<td width="50%"><img src="v2/docs/images/x-rods-carriage.png" alt="Xe X v2"><br><sub>Xe X bản v2 trên 2 ti φ10</sub></td>
</tr>
<tr>
<td><img src="docs/images/assembly-back-iso.png" alt="Mặt sau"><br><sub>Mặt sau: dock, tấm điện tử, giá cuộn</sub></td>
<td><img src="docs/images/parts-overview.png" alt="Chi tiết in"><br><sub>Toàn bộ chi tiết in theo hướng in</sub></td>
</tr>
</table>

## Thông số

| | |
|---|---|
| **Vùng in** | 235 × 235 × 235 mm |
| **Khung** | Nhôm 3030, 460 × 550 × 565 mm (toàn máy ≈ 560 × 605 × 575 mm) |
| **Động học** | CoreXY, NEMA17 48 mm, curoa GT2 6 mm chạy hai tầng |
| **Trục Z** | 3 × NEMA17 liền vít T8, bàn đỡ 3 điểm |
| **Bàn** | Nhôm đúc 245 × 245 × 8, tấm nhiệt silicon 220 V qua SSR |
| **Tool** | 4 × (Orbiter 2.0 + E3D V6 + quạt 3010 + EBB36 CAN) |
| **Điện tử** | BTT Octopus Pro, Raspberry Pi 4, Mean Well LRS-350-24, CAN bus |
| **Chi tiết in** | PETG đen và xanh lá, đã xoay sẵn hướng in, lọt bàn 255 × 255 mm |

## Bắt đầu nhanh

> Cần **OpenSCAD 2024+** (backend Manifold) và **Python 3**. Với bản v2, chạy các lệnh dưới đây trong thư mục `v2/`.

```bash
./scripts/build-cad.sh                            # xuất lại STL, ảnh và model preview
python3 scripts/check-assembly.py                 # chạy toàn bộ kiểm va chạm
python3 -m http.server 8765 --bind 127.0.0.1      # preview 3D tại http://127.0.0.1:8765/preview/
```

STL in được ngay nằm trong [`cad/stl/`](cad/stl) (v1.7) và [`v2/cad/stl/`](v2/cad/stl) (v2). Hậu tố `_xN` nghĩa là in N cái.

Preview web có thanh trượt X/Y/Z, hoạt ảnh đổi tool, mô phỏng in theo G-code (in 4 màu, 1 màu, chạy không, đổi đầu liên tục) và xem từng chi tiết in.

<details>
<summary><b>Cấu trúc repo</b></summary>

| Đường dẫn | Nội dung |
|---|---|
| `cad/config.scad` | Nguồn duy nhất cho mọi kích thước và trạng thái mô phỏng |
| `cad/parts/` | Chi tiết in, mỗi file một nhóm, có module xoay về hướng in |
| `cad/lib/` | Hàm hình học và mô hình linh kiện mua sẵn |
| `cad/cubion_assembly.scad` | Lắp ráp toàn máy, kiểm va chạm (`CHECK`) và xuất model preview (`GROUP`) |
| `cad/stl/` | STL in được, sinh tự động |
| `docs/` | Thiết kế, BOM, cấu hình Klipper, bảng chi tiết in, ốc vít, thứ tự lắp |
| `preview/` | Preview web three.js |
| `scripts/` | Build, kiểm va chạm, tính nhựa, chuyển STEP sang STL |
| `v2/` | Bản ti trượt, cùng cấu trúc |

</details>

## Tài liệu

| | v1.7 | v2 |
|---|---|---|
| Thiết kế tổng quan: quyết định, kích thước, trình tự đổi tool, Klipper, BOM | [Mở](docs/cubion-thiet-ke-tong-quan.md) | [Mở](v2/docs/cubion-thiet-ke-tong-quan.md) |
| CAD và chi tiết in: thông số in, ốc vít, thứ tự lắp, chỗ cần đo lại | [Mở](docs/cubion-cad-va-chi-tiet-in.md) | [Mở](v2/docs/cubion-cad-va-chi-tiet-in.md) |

> [!WARNING]
> Cubion XL mới là thiết kế, **chưa lắp và chạy thử thực tế**. Hãy in xe X, một tấm tool và một dock trước, thử với linh kiện thật rồi mới in toàn bộ. Tài liệu có liệt kê mọi kích thước cần đo lại.

## Giấy phép

Thiết kế Cubion (mã OpenSCAD, chi tiết in, tài liệu, preview và script) phát hành theo **[CC BY-SA 4.0](LICENSE)**.

Mô hình linh kiện của bên thứ ba trong `cad/stock/` và `v2/cad/stock/` giữ giấy phép gốc: xem `SOURCES.txt` trong các thư mục đó và [NOTICE](NOTICE). Mô hình Orbiter 2.0 theo CC BY-NC-SA, chỉ dùng phi thương mại.
