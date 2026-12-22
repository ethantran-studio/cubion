# AGENTS.md — Cubion XL

Hướng dẫn cho agent làm việc trong repo này. Lý do thiết kế và thông số đầy đủ nằm trong `docs/`; file này chỉ ghi cách làm việc và những bẫy đã gặp.

## Dự án

Cubion XL là máy in 3D tự thiết kế: CoreXY, khung nhôm 3030, **đổi đầu in tự động 4 tool** (Orbiter 2.0 clone + E3D V6 clone + board CAN EBB36 mỗi tool, khóa bằng servo), vùng in **235 × 235 × 235**, Klipper. Toàn bộ là mô hình OpenSCAD có tham số, kèm preview web three.js và tài liệu tiếng Việt.

- Thứ tự ưu tiên của chủ dự án: **chi phí → chất lượng in → gọn → êm → tốc độ**. Chọn linh kiện phổ thông, rẻ.
- Chi tiết in bằng **PETG** trên máy **255 × 255 × 255**: mọi STL phải lọt bàn 255, đã xoay sẵn hướng in, mặt chạm bàn ở z = 0, hạn chế support.
- Màu: đen `C_PETG` cho chi tiết chịu lực, xanh lá `C_ACCENT` cho khối góc, tay dock, vỏ quạt, hộp điện, ốp trang trí.
- Giao tiếp với chủ dự án bằng **tiếng Việt**.

## Hai bản song song: v1.7 (gốc) và v2 (`v2/`)

- Thư mục gốc (`cad/`, `docs/`, `preview/`, `scripts/`) là **v1.7**: ray MGN12, thanh X 3030. Giữ nguyên, chỉ sửa khi chủ dự án yêu cầu riêng cho v1.
- `v2/` là bản sao độc lập có cùng cấu trúc (`v2/cad`, `v2/docs`, `v2/preview`, `v2/scripts`): **ti trượt** X 2 × φ10 × 370 + LM10LUU, Y 2 × φ12 × 488 + LM12LUU, Z 3 × φ12 × 330 + LM12LUU, các cụm tháo lắp theo mô-đun. Mọi lệnh của v2 chạy từ `v2/` (`./scripts/build-cad.sh`, `python3 scripts/check-assembly.py`, preview ở `http://127.0.0.1:8765/preview/` khi bật server trong `v2/`).
- v2 giữ nguyên toạ độ béc, dock, curoa, Klipper. Ti X đặt trong vùng thanh 3030 cũ (`XR` trong `config.scad`), khối vòng bi Y (`y_block`) giữ đúng mặt bắt `Y_BLK_FACE` = 522. Tên `Y_RAIL_X` vẫn giữ (là trục khớp XY, x = 15 / 445), ti Y thật ở `YR_X` = 44 / 416.
- Chi tiết mới của v2 nằm trong `v2/cad/parts/rod_parts.scad` (khối vòng bi Y, kẹp ti Y, kẹp ti Z) và `z_bearing_cap` trong `z_parts.scad`. Kiểm mới: `rod_fit` (tham số `bed_top`), `x_cradle`, `x_lift` (đường tháo xe X). `check-assembly.py` của v2 đã có các kiểm này.
- Khi sửa một lỗi chung (tool, dock, điện tử…), hỏi chủ dự án có cần sửa cả hai bản không.

## Cấu trúc

| Đường dẫn | Nội dung |
|---|---|
| `cad/config.scad` | **Nguồn duy nhất** cho mọi kích thước (khung, vùng in, ray, toạ độ khớp, dock, Z, điện tử) và trạng thái mô phỏng (`xc`, `yb`, `bed_top`, `TOOL`) |
| `cad/lib/util.scad` | Hàm hình học: `span`, `xhole/yhole/zhole`, `cbox` (hộp vát cạnh), `chamfer_env` |
| `cad/lib/vitamins.scad` | Mô hình đơn giản của linh kiện mua sẵn (nhôm, ray, động cơ, V6, Orbiter, quạt, servo, công tắc, cuộn nhựa…). Khi `STOCK = true` (đầu `config.scad`) cụm đầu in gọi mô hình thật |
| `cad/lib/stock.scad`, `cad/stock/*.stl` | Mô hình linh kiện thật chuyển từ STEP (Orbiter, LDO 36STH20, EBB36, V6, 5015, 3010, DS3218, LJ12A3). Mỗi module đặt STL vào đúng hệ toạ độ của mô hình đơn giản cùng tên. Nguồn ghi trong mục 8 file CAD |
| `cad/parts/*.scad` | Mỗi file một nhóm chi tiết in. Có biến `PART` (và `SIDE`) + module `*_print()` xoay chi tiết về hướng in |
| `cad/cubion_assembly.scad` | Lắp ráp toàn máy, chế độ `CHECK` (kiểm va chạm) và `GROUP` (xuất model cho preview) |
| `cad/parts_overview.scad`, `cad/toolchanger_view.scad` | Ảnh tổng hợp chi tiết in, ảnh cận cụm đổi tool |
| `cad/stl/` | STL sinh ra bởi script build (không sửa tay). Hậu tố `_xN` = in N cái, file chứa 1 cái |
| `preview/index.html` | Preview three.js: thanh trượt X/Y/Z, đổi tool có hoạt ảnh, **mô phỏng in** (G-code giả lập, biên dạng gia tốc hình thang), tab chi tiết in |
| `preview/models/` | `*.3mf` theo nhóm, `config.json`, `parts.json` (sinh bởi script build) |
| `docs/cubion-thiet-ke-tong-quan.md` | Quyết định thiết kế, kích thước, cắt nhôm, cơ cấu đổi tool, điện tử, Klipper, BOM, mô phỏng |
| `docs/cubion-cad-va-chi-tiet-in.md` | Cách dùng CAD, thông số chốt, danh sách chi tiết in, ốc vít, thứ tự lắp, chỗ cần đo lại |
| `docs/images/` | Ảnh render (sinh bởi script build) |
| `scripts/` | `build-cad.sh`, `check-collision.sh`, `stl-volume.py`, `step2stl.py` |

## Lệnh

```bash
./scripts/build-cad.sh                                   # xuất lại toàn bộ STL, ảnh docs/images, model + config.json cho preview
./scripts/check-collision.sh -D 'CHECK="carriage"' -D xc=104 -D yb=317   # kiểm va chạm (chạy từ đâu cũng được)
python3 scripts/stl-volume.py cad/stl/*.stl              # thể tích + bounding box (tính nhựa, kiểm hướng in)
python3 -m http.server 8765 --bind 127.0.0.1             # ở thư mục gốc, mở http://127.0.0.1:8765/preview/
```

- Cần OpenSCAD bản 2024 trở lên, **luôn dùng `--backend Manifold`** (CGAL quá chậm).
- Server preview: chỉ bật khi cần xem, dùng `timeout` hoặc tắt sau khi xong; không để chạy nền mãi.
- STEP của hãng → STL: `python3 -m venv /tmp/stepenv && /tmp/stepenv/bin/pip install gmsh manifold3d numpy`, rồi `/tmp/stepenv/bin/python scripts/step2stl.py in.step cad/stock/out.stl --size 2 --simplify 0.05` (thêm `--exclude ten_khoi`, `--zmin z` khi cần). Script hợp các khối thành lưới kín và in bounding box để canh vị trí trong `stock.scad`.
- Thư mục linh kiện thật tên là `cad/stock/` (hook của môi trường chặn đường dẫn chứa chữ `vendor`, đừng đổi tên).

## Hệ toạ độ và biến chính

- Gốc ở góc **trước-trái-dưới** của khung. X: trái → phải, Y: trước → sau, Z: dưới → trên. Đơn vị mm.
- `xc` = tâm xe X = X đầu phun. `yb` = tâm block Y (= tâm thanh X theo Y). Mặt khớp tool `yc = yb + 38`, đầu phun Y = `yb + 70`. `bed_top` = mặt bàn nhôm; béc chạm bàn khi `bed_top = NOZZLE_Z`.
- Toạ độ firmware Klipper: gốc ở góc trước-trái vùng in (`BUILD_X0`, `BUILD_Y0`). Cảm biến Z lệch béc (−40, −49).
- Chi tiết trên xe X/tool dùng hệ local "khớp": x = tâm xe, y = 0 ở mặt khớp (+y về phía tool), z = 0 ở tâm khóa (`ZC`).
- Điện tử viết trong toạ độ tấm (`PX`, `PNL_*`), `elec_tf()` đặt lên mặt sau.

## Quy ước code

- Comment trong `.scad`, `.sh`, `.py` viết **tiếng Việt không dấu** (giữ phong cách hiện có). Tài liệu `.md` viết tiếng Việt có dấu, câu đầy đủ.
- **Không ghi cứng toạ độ tuyệt đối** trong file chi tiết. Suy ra từ `config.scad` (`TOP`, `FX`, `FY`, `MID_Z`, `YD`, `BED_C`…). Lần đổi khổ in 300 → 235 phải sửa tay nhiều chỗ ghi cứng (bulông khối góc, gá công tắc Y, tấm nhiệt bàn).
- Chi tiết mới: thêm module, thêm hướng in vào `*_print()`, thêm dòng `stl` vào `scripts/build-cad.sh`, thêm tên hiển thị vào `NAMES` trong `preview/index.html`, thêm ô vào `cad/parts_overview.scad`, và một chế độ `CHECK` nếu có thể chạm thứ khác.
- Dùng `chamfer_env`/`cbox` để vát cạnh ngoài kiểu khối lập phương vát góc (phong cách chung của máy).

## Bẫy OpenSCAD đã gặp

- Assembly `use` các file chi tiết: **biến** của file được `use` không nhìn thấy được (chỉ module/hàm). Triệu chứng: `WARNING: Ignoring unknown variable`. Cách sửa: bọc thành module/hàm trong file chi tiết, hoặc đưa hằng số vào `config.scad`.
- Gán biến ở top-level được đánh giá **theo thứ tự**: tham chiếu biến khai báo phía sau sẽ ra `undef`.
- File assembly chỉ render cả máy khi `CHECK == "" && GROUP == ""`. File nháp `include <cubion_assembly.scad>` phải thêm `-D 'GROUP="none"'`, nếu không sẽ xuất cả máy.
- Trong zsh, `$a` không tách từ: truyền từng `-D` riêng, đừng gom vào một biến.
- Cạnh chạm mặt sinh ra intersection thể tích 0 (`HIT vol=0.000`), đó là chỗ lắp ghép, chấp nhận được.

## Kiểm va chạm (bắt buộc sau mọi thay đổi hình học)

Các chế độ `CHECK` nằm cuối `cad/cubion_assembly.scad`. Bộ vị trí chuẩn với khổ 235 (tính lại nếu đổi `config.scad`):

| Kiểm | Tham số |
|---|---|
| `carriage` | 4 góc vùng in: `xc` 112.5 / 347.5 × `yb` 80 / 315; đường an toàn `yb` 317 với `xc` 104 / 356; vào dock `yb` 400 với `xc` 140 `TOOL=0` và `xc` 320 `TOOL=3`, cả `TOOL=-1 LOCK=0` |
| `gantry` | `yb` 80 và 400 |
| `joint` | `yb` 80 |
| `belts` | `yb` 80 `xc` 356; `yb` 400 `xc` 104 |
| `bed` | `bed_top` 127.7 và 367.7 |
| `bed_tool` | `bed_top` 367.7 |
| Không tham số | `coupling`, `beam`, `joint_idlers`, `front_idlers`, `corner`, `dock`, `dock_tools`, `endstop`, `accessories`, `spools`, `ptfe`, `rear`, `rear_parts`, `trim`, `tool_parts`, `carriage_parts` |

Kết quả **có chủ ý**, không phải lỗi:

- `carriage` ở `xc` = `XC_MAX` (356): ≈ 8 mm³, cần gạt công tắc X bị ép (điểm home X).
- `coupling`: ≈ 2,3 mm³, dư ép 0,3 mm của chốt khóa lên dốc tool.
- `bed_tool` ở bàn cao nhất: ≈ 0,75 mm³, chỉ đầu béc chạm bàn.
- `tool_parts` ≈ 1,5 mm³ và `carriage_parts` ≈ 0,06 mm³: mặt tiếp xúc giữa chi tiết in và lưới STL của hãng (Orbiter đặt trên ngàm, quạt áp hốc, horn áp moay-ơ). Lưới STEP lệch vài phần trăm mm nên không về 0. Nếu tăng lên vài mm³ trở lên là có chồng lấn thật, phải tách cặp ra xem.
- Mọi `vol=0.000`: chạm mặt ở chỗ lắp.

Chi tiết in mới: kiểm `zmin = 0` và kích thước ≤ 255 bằng `scripts/stl-volume.py`.

## Sau khi đổi thiết kế

1. Sửa `config.scad` / file chi tiết.
2. Chạy đủ các kiểm va chạm ở trên.
3. `./scripts/build-cad.sh`, xem lại `docs/images/assembly-front-iso.png` và `assembly-back-iso.png`.
4. Cập nhật **cả hai** file trong `docs/`: kích thước, bảng cắt nhôm, ray, Klipper (`position_*`, `z_positions`, `points`, `mesh_min/max`, điểm home Z), BOM, bảng chi tiết in (thể tích từ `stl-volume.py`), ốc vít, thứ tự lắp.
5. Nếu preview cần thông số mới, thêm vào chuỗi `CFG{...}` (`GROUP == "config"`) trong assembly; trang đọc từ `preview/models/config.json`, không ghi cứng số trong JS.

## Git và dữ liệu

- Chỉ commit khi chủ dự án yêu cầu. Repo mới có commit khởi tạo; `cad/`, `docs/`, `preview/`, `scripts/` chưa được commit.
- Trước thay đổi lớn, sao lưu `tar czf /tmp/cubion-<tên>-backup.tgz cad docs preview scripts` và ghi tên bản sao lưu vào đầu file tổng quan.
- File markdown chỉ đặt trong `docs/` (hoặc `plans/`), trừ `AGENTS.md`/`CLAUDE.md` và `README.md` (kèm bản dịch `README.vi.md`, `README.zh-CN.md`, `README.ru.md`, phải sửa đồng bộ cả 4) ở gốc.
- Mô hình STEP tải từ hãng chỉ dùng tham khảo; ghi nguồn khi đưa vào dự án.
