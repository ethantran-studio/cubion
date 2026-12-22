[English](README.md) | **Tiếng Việt** | [中文](README.zh-CN.md) | [Русский](README.ru.md)

# Cubion XL

Cubion XL là máy in 3D CoreXY mã nguồn mở có **bộ đổi đầu in tự động 4 tool**, thiết kế từ đầu bằng OpenSCAD. Vùng in 235 × 235 × 235 mm, khung nhôm định hình 3030, chi tiết in bằng PETG vừa máy in 255 mm. Mục tiêu là một máy in nhiều màu, nhiều vật liệu giá rẻ, dùng linh kiện phổ thông.

![Lắp ráp Cubion XL](docs/images/assembly-front-iso.png)

## Điểm chính

- **4 tool độc lập**. Mỗi tool có bộ đùn trực tiếp Orbiter 2.0, hotend E3D V6, quạt 3010 và board CAN BTT EBB36, nên chỉ cần 1 dây 4 lõi.
- **Khớp động học và khóa servo**. Ba bi thép 6 mm trên xe X tựa vào ba cặp chốt 3 mm trên tool. Servo DS3218 xoay chốt ngang leo lên hai dốc để ép chặt tool, không cần lò xo hay nam châm.
- **Dock xếp một hàng ở mặt sau**, nằm gọn trong hành trình X nên khung không phải rộng thêm.
- **Làm mát mẫu dùng chung**: một quạt 5015 cố định trên xe X, ống gió hai nhánh thổi vào béc từ hai bên.
- **Tự cân bàn**: ba động cơ Z độc lập (`Z_TILT_ADJUST`) cộng cảm biến cảm ứng LJ12A3 để đo lưới bàn.
- **Klipper** chạy trên BTT Octopus Pro và Raspberry Pi 4, nối CAN bus tới các tool. Nguồn và board gắn ở mặt ngoài phía sau.
- **Tham số hóa hoàn toàn**: mọi kích thước nằm trong `cad/config.scad`, có kiểm va chạm trên toàn hành trình.

![Cận cảnh cụm đổi tool](docs/images/toolchanger-closeup.png)

## Hai phiên bản

| | v1.7 (thư mục gốc) | v2 (`v2/`) |
|---|---|---|
| Dẫn hướng | Ray MGN12H: Y 2 × 400, X 1 × 300 trên thanh 3030, Z 3 × 350 | Ti trượt: X 2 × φ10 × 370 (LM10LUU), Y 2 × φ12 × 488 (LM12LUU), Z 3 × φ12 × 330 (LM12LUU) |
| Bảo trì | Thông thường | Theo mô-đun: gantry, xe X, bàn và từng cụm Z tháo nguyên khối bằng lục giác 2,5 và 5. Ti giữ bằng kẹp bổ đôi, ren dùng ốc cấy nóng |
| PETG (ước tính) | 1,7–2,0 kg | 1,9–2,2 kg |

Hai bản dùng chung vị trí béc, dock, đường curoa và cấu hình Klipper. v2 rẻ hơn và dễ bảo trì hơn, còn v1.7 cứng vững hơn.

![Xe X v2 trên 2 ti φ10](v2/docs/images/x-rods-carriage.png)

## Thông số

| Hạng mục | Giá trị |
|---|---|
| Vùng in | 235 × 235 × 235 mm |
| Khung | Nhôm 3030, 460 × 550 × 565 mm |
| Kích thước toàn máy | ≈ 560 × 605 × 575 mm (giá cuộn bên phải, điện tử phía sau) |
| Động học | CoreXY, NEMA17 48 mm, curoa GT2 6 mm chạy hai tầng |
| Trục Z | 3 × NEMA17 liền vít T8, bàn đỡ 3 điểm |
| Bàn | Nhôm đúc 245 × 245 × 8, tấm nhiệt silicon 220 V qua SSR |
| Tool | 4 × (Orbiter 2.0 + V6 + EBB36 CAN) |
| Firmware | Klipper |
| Chi tiết in | PETG đen và xanh lá, đã xoay sẵn hướng in, lọt bàn 255 × 255 mm |

## Cấu trúc repo

| Đường dẫn | Nội dung |
|---|---|
| `cad/` | Mô hình OpenSCAD: `config.scad` (mọi kích thước), `parts/` (chi tiết in), `lib/` (hàm tiện ích, linh kiện mua sẵn), `cubion_assembly.scad` (lắp ráp và kiểm va chạm) |
| `cad/stl/` | STL in được ngay. Hậu tố `_xN` nghĩa là in N cái |
| `docs/` | Thiết kế tổng quan, BOM, cấu hình Klipper, bảng chi tiết in, ốc vít, thứ tự lắp |
| `preview/` | Preview 3D trên web (three.js): thanh trượt X/Y/Z, hoạt ảnh đổi tool, mô phỏng in, xem từng chi tiết |
| `scripts/` | Script build, kiểm va chạm, tính thể tích, chuyển STEP sang STL |
| `v2/` | Bản v2 dùng ti trượt, cùng cấu trúc |

## Bắt đầu nhanh

Cần OpenSCAD 2024 trở lên (có backend Manifold) và Python 3.

```bash
# Xuất lại toàn bộ STL, ảnh và model cho preview
./scripts/build-cad.sh

# Chạy toàn bộ kiểm va chạm
python3 scripts/check-assembly.py

# Mở preview 3D tại http://127.0.0.1:8765/preview/
python3 -m http.server 8765 --bind 127.0.0.1
```

Với bản v2, chạy các lệnh trên trong thư mục `v2/`.

![Chi tiết in](docs/images/parts-overview.png)

## Tài liệu

- [Thiết kế tổng quan](docs/cubion-thiet-ke-tong-quan.md): các quyết định, kích thước, trình tự đổi tool, điện tử, Klipper và BOM.
- [CAD và chi tiết in](docs/cubion-cad-va-chi-tiet-in.md): cách dùng CAD, thông số in, ốc vít, thứ tự lắp, những chỗ cần đo lại trên linh kiện thật.
- Bản v2: [thiết kế tổng quan](v2/docs/cubion-thiet-ke-tong-quan.md), [CAD và chi tiết in](v2/docs/cubion-cad-va-chi-tiet-in.md).

## Tình trạng

Đây là dự án thiết kế, chưa lắp và chạy thử thực tế. Nên in và thử xe X, một tấm tool và một dock với linh kiện thật trước khi in toàn bộ. Tài liệu có liệt kê các kích thước cần đo lại.

## Giấy phép

Thiết kế Cubion (mã OpenSCAD, chi tiết in, tài liệu, preview và script) phát hành theo [CC BY-SA 4.0](LICENSE).

Mô hình linh kiện của bên thứ ba trong `cad/stock/` và `v2/cad/stock/` giữ giấy phép gốc (xem `SOURCES.txt` trong các thư mục đó và [NOTICE](NOTICE)). Mô hình Orbiter 2.0 theo CC BY-NC-SA, chỉ dùng phi thương mại.
