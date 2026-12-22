# Cubion XL v2: mô hình CAD và chi tiết in PETG (ti trượt φ10/φ12, khổ in 235, 4 tool)

Đây là tài liệu của bản v2 trong thư mục `v2/`; mọi lệnh dưới đây chạy từ `v2/`. Bản v1.7 (ray MGN12) vẫn ở thư mục gốc. Mô hình viết bằng OpenSCAD và có tham số. Mọi kích thước nằm trong `cad/config.scad`: sửa một chỗ là các chi tiết và bản lắp ráp cập nhật theo. Lý do của từng lựa chọn thiết kế nằm trong `cubion-thiet-ke-tong-quan.md`.

![Lắp ráp, nhìn trước](images/assembly-front-iso.png)
![Lắp ráp, nhìn sau](images/assembly-back-iso.png)

## 1. Cách dùng

| Việc | Lệnh / file |
|---|---|
| Xem preview 3D trên trình duyệt | Chạy `python3 -m http.server 8765` ở thư mục gốc, mở `http://127.0.0.1:8765/preview/` (cần internet để tải three.js). Có thanh trượt X/Y/Z, nút chọn tool T0–T3 kèm hoạt ảnh đổi tool, phần **Mô phỏng in** (bản in 4 màu, in 1 màu, chạy không, đổi đầu liên tục; xem mục 10 file tổng quan), và tab xem từng chi tiết in |
| Xem lắp ráp 3D | Mở `cad/cubion_assembly.scad` bằng OpenSCAD, bấm F5 |
| Xem máy ở vị trí khác | Sửa `xc`, `yb`, `bed_top`, `TOOL` ở cuối `cad/config.scad` (`TOOL = -1` là xe X không mang tool). `LOCK` trong file lắp ráp: 90 là khóa, 0 là mở |
| Xuất lại toàn bộ STL, ảnh và model preview | `./scripts/build-cad.sh` (cần OpenSCAD có backend Manifold, bản 2024 trở lên) |
| Kiểm tra va chạm | `./scripts/check-collision.sh -D 'CHECK="carriage"' -D xc=104 -D yb=317`. `OK` là không chạm, `HIT vol=0.000` là chỉ chạm mặt ở chỗ lắp. Bộ vị trí chuẩn và các chỗ chạm có chủ ý ghi trong `AGENTS.md` |
| Ảnh cận cụm đổi tool | `cad/toolchanger_view.scad` |
| Mô hình linh kiện thật | `STOCK = true` ở đầu `cad/config.scad` dùng STL chuyển từ STEP trong `cad/stock/` (xem mục 8). `false` thì dùng mô hình hộp đơn giản, render nhanh hơn |

Chạy `python3 scripts/check-assembly.py` để kiểm 66 trường hợp với cấu hình 4 tool. Các kiểm bổ sung gồm `x_cradle` (nôi vòng bi X với vòng bi, ti X, mặt nạ), `x_lift` (đường tháo xe X: nhấc 10 mm rồi lùi 45 mm), `rod_fit` (khối vòng bi Y, kẹp ti Y/Z, gá động cơ Z, xe Z và khớp XY với ti, vòng bi, động cơ), `menpo_fit` (giáp với mặt đen và vỏ), `grille_fit` (mặt đen với vỏ xanh, tấm logo và chi tiết xe), `hub_fit` (bao quay moay-ơ), `carriage_bolts` (thân vít quạt và mặt nạ với linh kiện), `tool_fit` (ốp, ngàm và tấm tool), `duct_fit` (ống gió với xe), `spool_fit` (trục và vòng bi với giá cuộn), `spool_bolts` và `dock_bolts` (đường lắp vít M6). Đây là kiểm hình học tại các vị trí mẫu. Chưa mô phỏng biến dạng, độ bền ren, dây mềm hay toàn bộ đường xoay của dụng cụ.

Các chế độ `CHECK`: `cover_fit` (mặt nạ với chi tiết in trên xe và tấm khuếch tán), `carriage`, `coupling`, `joint`, `gantry`, `beam`, `joint_idlers`, `front_idlers`, `belts`, `corner`, `dock`, `dock_tools`, `bed`, `bed_tool`, `rear` (cụm điện tử mặt sau với khung, dock, tool, que đỡ dây), `rear_parts`, `endstop` (gá và công tắc Y với khung, idler trước, curoa), `accessories` (que đỡ dây và giá cuộn với mọi thứ đứng yên), `spools` (cuộn với gá, vòng chặn, ống PTFE), `ptfe` (ống PTFE với cuộn, trục, gá và khung), `trim` (ốp trang trí với mọi thứ đứng yên), `tool_parts` (chi tiết in của tool với Orbiter, V6, quạt 3010, EBB36 thật), `carriage_parts` (xe X, ống gió, mặt nạ, tấm logo với servo, quạt 5015, cảm biến thật). Đặt `SHOW_ACCESSORIES = false` để ẩn que đỡ dây và giá cuộn.

STL nằm trong `cad/stl/` và **đã xoay sẵn theo hướng in**. Hậu tố `_xN` nghĩa là in N cái; file chỉ chứa 1 cái.

## 2. Thông số chốt sau khi dựng CAD

| Mục | Giá trị |
|---|---|
| Khung 3030 | 460 × 550 × 565 mm |
| Toàn máy | ≈ 560 (R, gồm giá cuộn bên phải) × 605 (S, gồm điện tử phía sau) × 575 (C, gồm chân) mm; cuộn tầng trên cao tới ≈ 695, đầu que đỡ dây ≈ 1060 |
| Vùng in | 235 × 235 × 235 mm, góc trước-trái ở (112,5, 150) toạ độ khung |
| Đầu phun | X = tâm xe X, Y = tâm khối vòng bi Y + 70, Z = 367,7 |
| Hành trình bàn | Mặt bàn 367,7 (chạm béc) đến 127,7 |
| 4 dock | X = 140, 200, 260, 320; mặt khớp Y = 438 |
| Đường an toàn đổi tool | Mặt khớp Y = 355 |
| Giới hạn mềm firmware | X −8,5…244,3, Y −2…320, Z 0…235 (tính từ gốc vùng in) |
| Công tắc X | Trên xe X, tác động khi xe ở X ≈ 356,8 (khung), tức X = 244,3. Chặn cứng ở 358,8 |
| Công tắc Y | Trên trụ trước-trái, tác động khi khối vòng bi Y ở ≈ 78 (khung), tức Y = −2. Chặn cứng ở 76 |

Các giới hạn trên lấy từ kiểm va chạm. Mọi chế độ đều qua:

- `carriage`: xe X có tool ở 4 góc vùng in, và ở X 104/356 khi Y ở đường an toàn (khối vòng bi Y ở 317).
- Công tắc: `joint` sạch ở khối vòng bi Y = 80; ở 78 khớp XY ép cần gạt Y (đúng điểm tác động); ở 76 chạm thân công tắc và khối idler (chặn cứng). `carriage` ở X 356 thì cần gạt X chạm tấm đầu khớp phải (8 mm³, cần gạt bị ép, đúng ý), xa hơn thì ép sâu dần. `endstop` chỉ chạm mặt (đế gá áp trụ).
- `accessories` chỉ chạm mặt (gá cuộn áp mặt ngoài dầm cạnh phải, kẹp que áp mặt sau dầm sau trên). `spools` và `ptfe` sạch: ống PTFE tầng dưới đi lên trong khe giữa mặt khung và cuộn tầng trên. `rear` sạch: tấm điện tử không chạm khung, dock, tool hay kẹp que.
- Lấy/trả tool ở cả 4 dock (khối vòng bi Y ở 355, 390 và 400), cả khi xe trống (khóa mở) và khi đang mang đúng tool đó.
- `gantry`, `joint`, `belts`: ở đầu trước và cuối sau hành trình Y. `beam` và `corner` chỉ chạm mặt (thể tích 0), là chỗ lắp ghép.
- `bed`: mặt bàn ở 127,7 và 367,7. `bed_tool` ở 367,7 chỉ có đầu béc chạm mặt bàn (≈ 0,75 mm³ với béc thật).
- `tool_parts` (≈ 1,5 mm³) và `carriage_parts` (≈ 0,06 mm³) chỉ là mặt tiếp xúc: đáy Orbiter đặt trên mặt ngàm V6, quạt 3010 áp đáy hốc, quạt 5015 áp tấm xe, horn servo áp moay-ơ. Lưới STL của hãng lệch vài phần trăm mm nên thể tích không về đúng 0.
- `coupling` báo chồng 2,3 mm³ ở chốt khóa và dốc. Đó là 0,3 mm dư ép **có chủ ý** để khóa chặt tool.

## 3. Bố trí cơ khí

- **Khung**: 4 dầm cạnh 550 ở trên và dưới, 4 trụ góc 485 kẹp giữa, 4 dầm trước/sau 400. Thêm 2 dầm cạnh giữa ở z = 400, 2 trụ Z trái/phải (y 182,5–212,5), 1 trụ Z sau ở giữa mặt sau, và dầm dock 400 ở mặt sau (z 471–501).
- **Trục Y** (v2): 2 ti φ12 × 488 (y 31–519, hở 1 mm với mỗi dầm) sát mặt trong dầm cạnh trên, tâm x = 44 / 416, z = 550. 4 kẹp `y_rod_clamp` (dài 16 mm theo Y) áp mặt sau dầm trước và mặt trước dầm sau, mỗi kẹp 1 vít M6 × 12 ở x = 58 (402) vào rãnh, lưỡi khóa 2 mm cắm vào rãnh chống xoay, khe bổ đôi phía trên và 1 vít M3 ngang qua khe. Khối góc sau đã khoét chỗ cho kẹp sau, vít M6 bắt dầm sau của khối góc dời từ x = 60 sang 74.
- **Khối vòng bi Y** (`y_block_L/R`): mặt dưới ở z = 522 (mặt bắt block MGN cũ), đế dày 12,5 nằm dưới dầm cạnh cách 0,5 mm, ổ LM12LUU Ø21,2 dài 59 nằm cạnh mặt trong dầm. Khe bổ đôi phía trong với 2 tai, 2 vít M3 × 16 đứng (đầu ở trên, ốc cấy ở tai dưới). 4 ốc cấy M3 ở đế (±10, ±10) nhận vít từ khớp XY. Mặt dưới có 2 hốc Ø7 nhường đầu vít trục idler khớp.
- **Khớp XY** (`xy_joint_L/R`): tính từ mặt dưới khối vòng bi Y đi xuống: đế 5, khe curoa B, tấm 4, khe curoa A, tấm 5, rồi hộp 30 mm. 4 vít M3 × 16 bắt ngược lên khối vòng bi Y. Tấm đầu (x 36–44 local) có 2 lỗ ti X Ø10,15 kèm ụ ôm từ x 30, khe bổ đôi từ tâm ti xuống đáy, 1 vít M3 × 25 nằm ngang theo Y (đầu chìm ở mặt trước / mặt sau khớp, ốc cấy phía bên kia khe). Trục idler khớp giờ vặn vào ốc cấy nóng ở mặt dưới tấm PL1 (ép trước khi lắp ti X).
- **Gantry X** (v2): 2 ti φ10 × 370 (x 45–415). Ti trước ở y = khối vòng bi Y − 12, z = 483; ti sau ở y + 17, z = 479. Hai ti chiếm chỗ thanh 3030 cũ nên xe X, mặt nạ, servo và đường curoa không đổi vị trí. Mặt nạ cắt bỏ phần phía sau y = −62,5 và trên z = +25 (hệ khớp) để nhường nôi vòng bi trước.

![Xe X trên 2 ti φ10](images/x-rods-carriage.png)
- **CoreXY**: động cơ A ở góc sau-phải, B ở góc sau-trái. Thân 48 mm treo dưới khối góc.
  - Curoa A: xe X trái → khớp trái → idler sau-trái → động cơ A → idler trước-phải → khớp phải → xe X phải.
  - Curoa B: xe X trái → khớp trái → idler trước-trái → động cơ B → idler sau-phải → khớp phải → xe X phải.
  - Đường curoa ngang phía sau: A ở y = 558,85, B ở y = 569,85.
- **Khối góc sau** (`motor_mount_L/R`, xanh lá): vách sau áp vào mặt trước trụ sau và dầm sau trên (3 vít M6 nằm ngang). Tấm đỡ động cơ và nắp vươn ra trước, idler góc kẹp giữa bằng vít M3 dài + ống đệm. Chữ CUBION XL khắc trên nắp.
- **Khối idler trước** (`front_idler_L/R`, xanh lá): treo dưới dầm trước, 2 vít M6 qua lỗ dài 3 mm để căng curoa.
- **Xe X** (`x_carriage`): tấm cao 136 mm, phía trên có 2 nôi vòng bi LM10LUU (dài 59, ôm nửa trên ổ, hở phía dưới; Ø19,2, 2 gờ chặn đầu lỗ Ø14), nối với tấm bằng bản ngang dày 6 mm, đỉnh ở z = +48 (dưới mép curoa A 1 mm). Mỗi nôi có 2 cặp khe dây rút ở x = ±16; dây rút ổ sau đi qua đường hầm dưới khối kẹp curoa. Trên tấm có kẹp curoa (đầu trên), 3 hốc bi, lỗ vòng bi Ø13 cho trục khóa, 2 đế bắt servo kéo đến y = −31,1 mm, có rãnh tránh gân tai phải (lỗ cách 49,5 × 10 theo DS3218 thật), cánh bắt cảm biến (dừng ngoài thân quạt 5015) và 2 lỗ chéo bắt quạt 5015 ở (23, +20) và (−20, −18) so với tâm quạt.
- **Ống gió** (`part_fan_duct`): hộp chia gió nằm ngay dưới đáy tấm xe X (cách 0,6 mm), nhận gió từ miệng 5015 qua cổ chụp 3 mặt, rồi tách 2 nhánh chạy ra sau ôm 2 bên khối nhiệt (cách khối 5 mm). Mỗi nhánh có khe thổi 12 mm ở mặt trong, chúc xuống 22° vào đầu béc. Đáy ống cao hơn béc 2 mm. Bắt vào đáy tấm xe X bằng 2 vít M3 × 16 từ dưới lên. Trong hộp chia gió có 5 cột Ø3 đỡ nắp khi in.
- **Mặt nạ xe X** (`carriage_cover`, xanh lá) che servo và quạt 5015. Thân mặt nạ cao 116 mm, vát hai vai và thu hẹp ở đáy. Tính cả má che cảm biến, chiều cao là 121,3 mm. Mép má cách mặt bàn 12 mm khi béc chạm bàn. Mặt đen `intake_grille` dày 1,8 mm, giáp `menpo` nổi thêm 8 mm. Cửa hút phía trước còn khoảng 736 mm² theo hình chiếu qua cả ba lớp, so với 1.128 mm² ở v1.6. Mỗi bên hông có bốn khe rộng 4 mm, thay cho ba khe nhỏ bên trái. Diện tích hình chiếu không cho biết lưu lượng thực. Cần thử làm mát mẫu và tiếng ồn của quạt 5015 khi đã lắp đủ giáp. Chữ CUBION khoét xuyên vách trước kiểu stencil (B và O giữ thanh nối 1,2 mm). Phía sau chữ là `logo_diffuser_clear` in bằng PETG trong: chữ nổi lọt vào lỗ khoét, phẳng mặt ngoài; mặt sau có hốc giữ đoạn LED WS2812B 3 bóng. LED nối cổng RGB của Octopus qua cáp xe X. Mép phải có tai chữ U giữ công tắc X: thân công tắc áp mép tấm, mặt có cần gạt hướng ra ngoài (+x), 2 vít M2 tự ren vào tấm trước của tai. Cần gạt chạm tấm đầu khớp XY phải; tấm đầu này nay kéo hết chiều sâu khớp (y −26…42) để làm mặt gạt.
- **Gá công tắc Y** (`y_endstop_mount`): bắt vào mặt sau trụ trước-trái (y = 30) bằng 2 vít M6, nằm ngay dưới khối idler trước. Công tắc dựng đứng, mặt có cần gạt hướng ra sau, phẳng với mặt sau khối idler (y = 50). Mặt trước hộp khớp XY trái ép cần gạt.
- **Tool**: tấm tool 54 × 80 × 12, 3 cặp rãnh chốt ở mặt trước, lỗ chìa khóa và 2 dốc ở giữa, 2 tai chốt dock trên đỉnh. Ngàm V6 liền tấm rộng 48 mm; 2 đầu ngàm nhô ra sau thành 2 tai bắt Orbiter (vít M3 × 12 từ dưới lên, cách nhau 37 mm, thẳng hàng với đường sợi theo X, đúng lỗ bắt của Orbiter 2.0 chính hãng). Kẹp V6 (`v6_clamp`) nằm giữa 2 tai, 2 vít kẹp ở ±9 mm ngang cổ V6.
- **Ốp tool** (`tool_cowl_1…4`, xanh lá): hộp vát góc kiểu Rat Rig ôm tản nhiệt V6, 3 bậc cao dần về phía sau. Mặt trước phẳng với mặt khớp tấm tool và khắc số tool 1–4 giữa hai vạch nghiêng (nhìn thấy khi tool nằm trong dock). Quạt 3010 nằm trong hốc ở mặt sau, thổi về phía trước qua tản nhiệt; gió thoát ra 6 khe hai bên. Bậc trước chừa 0,3 mm quanh mép tấm tool. Đáy ốp ngang đáy tản nhiệt, cách khối nhiệt khoảng 2 mm. Bắt bằng 2 vít M3 từ dưới lên ốc cấy ở đáy ngàm.
- **EBB36** bắt sau động cơ Orbiter bằng 2 vít dài qua tai động cơ với cột đệm 8 mm. Tool dài khoảng 88 mm tính từ mặt khớp (tới chân cắm EBB36).
- **Ốp trang trí** (`trim.scad`): 8 ốp góc khung (`corner_cap_top/bottom`, 2 vít M6 mỗi cái; ốp dưới che luôn chân máy), 2 nắp che động cơ XY treo dưới khối góc sau (`xy_motor_cover_L/R`, 2 vít M3 vào ốc cấy trên tấm đỡ động cơ), nẹp PVC xanh che các rãnh 3030 ngoài không bắt gì (mua sẵn).
- **Dock** (`dock_hood`): bích 30 × 6 bắt vào dầm dock, tay 2 nhánh vươn ra trước tới đỉnh tool, mang 2 chốt 4 × 25. Miệng khe PTFE và lỗ ép chốt được vát. Hai cửa phía trên cho phép thả vít M6 vào hốc.
- **Trục Z**: 3 cụm ở trái, phải và sau, mỗi cụm 1 ti φ12 × 330 (z 50–380, cách mặt trụ 14,5 mm) + 2 kẹp `z_rod_clamp` (cao 14, tai ôm mặt bên trụ, 1 vít M6 × 10 vào rãnh bên, khe bổ đôi + 1 vít M3) + động cơ liền vít T8 300 + gá động cơ (`z_motor_mount`, 2 vít M6 vào dầm dưới; gân đã cắt tránh thân động cơ). Xe Z (`z_carriage`) có nửa ổ LM12LUU, lỗ ống cho thanh 2020, tay đỡ đai ốc T8; nắp `z_bearing_cap` ôm nửa ổ còn lại bằng 4 vít M3 × 16 vặn từ phía trong máy vào ốc cấy ở nắp.
- **Thanh đỡ dây**: 5 `umbilical_clip` bắt mặt sau dầm sau trên (z 550) ở X = 140, 200, 260, 320 và 230. Ống cắm que bắt đầu cao hơn mặt trên khung 9 mm, nghiêng ra trước 15°.
- **Giá cuộn bên phải**: 4 `spool_holder` bắt mặt ngoài dầm cạnh phải (x = 460), mỗi gá 2 vít M6. `spool_holder_low` (2 cái) trên dầm cạnh giữa, trục ở z 415. `spool_holder_high` (2 cái) trên dầm cạnh trên, trục ở z 595. Tâm cuộn theo y: 117,5, 222,5, 327,5, 432,5, cuộn chẵn ở tầng dưới. Tính từ mặt khung theo x: tấm áp 0–6, bạc trục 6–14, hub 15–18, cuộn 18–83, hub 83–86, vòng chặn 86–96. Cột dẫn PTFE ở phía trước trục, lỗ ống cao hơn trục 150 mm.
- **Điện tử phía sau**: tấm mica 3 mm phủ mặt ngoài sau (x 0–460, z 20–460), cách khung 6 mm, 6 vít M6 (2 trụ sau ở z 300/440, dầm sau dưới ở x 130/400). Tầng dưới: nguồn LRS-350-24 (x 25–240) với `psu_clip` và `psu_cap` (ổ AC-01), SSR-25DA bên cạnh (x 315–377). Nắp board có 6 cửa dây bo góc, mỗi cửa 21 × 26 mm, gân giữa rộng 5 mm để buộc dây. Tầng trên (z 203–422): Octopus Pro và Pi 4 dưới `board_cover` (quạt 6015). Trong `electronics.scad`, các module viết theo toạ độ tấm, `elec_tf()` đặt chúng ra mặt sau.

![Nhìn bên](images/assembly-side.png)

## 4. Danh sách chi tiết in (PETG)

| File STL | SL | Kích thước (mm) | Thể tích (cm³/cái) | Màu | Ghi chú in |
|---|---|---|---|---|---|
| `xy_joint_L` / `_R` | 1 + 1 | 58 × 64 × 68 | 107,6 | Đen | Mặt trước úp xuống, không cần support |
| `y_block_L` / `_R` (v2) | 1 + 1 | 64 × 42 × 59 | 49,5 | Đen | Mặt trước úp xuống, lỗ vòng bi dựng đứng nên tròn |
| `y_rod_clamp_x2` + `_mirror_x2` (v2) | 2 + 2 | 36 × 26 × 18 | 11,2 | Đen | Mặt có đầu vít M6 úp xuống. Bản thường cho trước-trái và sau-phải |
| `front_idler_L` / `_R` | 1 + 1 | 50 × 50 × 32 / 46 | 29,1 / 42,5 | Xanh | Mặt áp dầm úp xuống |
| `motor_mount_L` / `_R` | 1 + 1 | 81 × 73 × 80 | 96–98 | Xanh | Mặt ngoài úp xuống, nắp và tấm in bắc cầu |
| `x_carriage` | 1 | 88 × 136 × 61,5 | 117,9 | Đen | **Mặt khớp úp xuống** để mặt này phẳng nhất. Infill 50 %. Nôi vòng bi in nằm ngang, nửa vòm trên in được không cần support |
| `lock_hub` | 1 | Ø24 × 4 | 1,5 | Đen | |
| `part_fan_duct` | 1 | 52 × 67 × 14 | 12,0 | Đen | Đáy úp xuống. Nắp hộp chia gió in bắc cầu giữa các cột Ø3, không cần support |
| `tool_plate_x4` | **4** | 54 × 80 × 34 | 48,4 | Đen | **Mặt khớp úp xuống**. Infill 50 %, 5 vách |
| `v6_clamp_x4` | **4** | 27 × 13 × 12 | 2,5 | Đen | |
| `tool_cowl_1` … `_4` | 1 mỗi số | 35 × 38 × 53 | 10,6 | Xanh | Mặt trước (có số) úp xuống. Vách sau in bắc cầu qua lỗ quạt |
| `dock_hood_x4` | **4** | 48 × 30 × 66 | 31,9 | Xanh | Mặt sau bích úp xuống, lỗ chốt thẳng đứng nên tròn và đúng cỡ |
| `z_carriage_x2` + `z_carriage_mirror` | 2 + 1 | 60 × 90 × 38 | 46,6 | Đen | Mặt áp nắp ổ úp xuống. Bản mirror dùng cho cụm phải |
| `z_bearing_cap_x3` (v2) | **3** | 60 × 46 × 13 | 24,9 | Đen | Mặt áp trụ úp xuống |
| `z_rod_clamp_x4` + `_mirror_x2` (v2) | 4 + 2 | 26 × 33 × 14 | 9,9 | Đen | Mặt dưới úp xuống. Bản mirror cho cụm phải |
| `z_motor_mount_x3` | **3** | 41 × 46 × 61 | 25,0 | Đen | Vách đứng úp xuống |
| `y_endstop_mount` | 1 | 26 × 50 × 18 | 7,7 | Đen | Mặt áp trụ úp xuống |
| `umbilical_clip_x5` | **5** | 67 × 19 × 22 | 9,7 | Xanh | Nằm nghiêng, mặt bên úp xuống |
| `spool_holder_low_x2` | **2** | 16 × 177 × 60 | 39,1 | Đen | Nằm nghiêng, mặt bên cột dẫn úp xuống. Infill 40 % |
| `spool_holder_high_x2` | **2** | 16 × 222 × 60 | 63,4 | Đen | Như trên (cột dài hơn vì trục cao hơn dầm 45 mm) |
| `spool_hub_x8` | **8** | Ø66 × 15 | 19,8 | Đen | Flange úp xuống, ép vòng bi 608 sau khi in |
| `spool_collar_x4` | **4** | Ø20 × 10 | 2,2 | Đen | Đai ốc M3 nhét vào khe |
| `foot_x4` | **4** | 30 × 30 × 10 | 7,0 | Đen | Dán đế cao su |
| `psu_cap` | 1 | 157 × 90 × 45 | 72,3 | Xanh | Mặt ngoài (có lỗ ổ cắm) úp xuống |
| `psu_clip` | 1 | 135 × 43 × 33 | 22,7 | Đen | |
| `board_cover` | 1 | 219 × 218 × 40 | 198,7 | Xanh | Mặt có quạt úp xuống. Gần kín bàn 255, in riêng một mẻ |
| `panel_spacer_x6` | **6** | Ø14 × 6 | 0,7 | Đen | |
| `corner_cap_top_x4` | **4** | 48 × 48 × 48 | 18,2 | Xanh | Nắp úp xuống |
| `corner_cap_bottom_x4` | **4** | 53 × 48 × 48 | 13,7 | Xanh | Mặt ngoài úp xuống |
| `xy_motor_cover_L` / `_R` | 1 + 1 | 48 × 55 / 66 × 51 | 16,4 / 19,5 | Xanh | Úp ngược, tai bắt nằm trên bàn |
| `carriage_cover` | 1 | 78 × 121,3 × 42,5 | 30,1 | Xanh | Mặt trước úp xuống |
| `intake_grille` | 1 | 63 × 105 × 5,8 | 8,1 | Đen | Mặt chữ úp xuống, chốt hướng lên |
| `menpo` | 1 | 70 × 91 × 8 | 6,8 | Xanh | Lưng phẳng úp xuống, mũi hướng lên |
| `logo_diffuser_clear` | 1 | 64 × 14 × 10,8 | 4,9 | **Trong** | PETG trong hoặc tự nhiên, mặt sau (hốc LED) úp xuống. Infill 100 % để sáng đều |

Tổng thể tích đặc (đã nhân số lượng) khoảng 2446 cm³: 956 cm³ xanh, 1485 cm³ đen, 5 cm³ trong (v1.7: 2195 cm³). Với 4–5 vách và infill 25–50 %, dự kiến tốn **1,9–2,2 kg PETG**: khoảng 0,75 kg xanh, phần còn lại đen, cộng vài gam PETG trong. Riêng giá cuộn và que đỡ dây chiếm khoảng 0,35 kg; có thể in sau cùng. Chi tiết lớn nhất là `board_cover` (219 × 218), vẫn lọt bàn 255.

![Toàn bộ chi tiết in](images/parts-overview.png)

### Thông số in đề xuất (PETG, đầu phun 0.4)

| Mục | Giá trị |
|---|---|
| Lớp | 0,2 mm (tấm tool và xe X nên dùng 0,16 mm) |
| Vách | 4, riêng tấm tool và xe X 5 |
| Đáy/đỉnh | 5 lớp |
| Infill | 50 % gyroid cho xe X, tấm tool, khớp XY, khối góc. 25–30 % cho phần còn lại |
| Nhiệt độ | 235–245 °C đầu phun, 75–80 °C bàn |
| Quạt | 30–50 % |
| Bù lỗ | In thử 1 chi tiết. Nếu lỗ M3 chật, chỉnh "XY hole compensation" khoảng +0,1 mm |

- Mặt khớp của `x_carriage` và `tool_plate` phải phẳng. Không dùng brim dày ở mặt này; nếu bàn in không phẳng thì in trên tấm kính.
- PETG mềm ở khoảng 80 °C. Ốp tool chỉ an toàn khi quạt 3010 **luôn chạy** lúc hotend nóng: đặt quạt tự bật khi trên 50 °C, kể cả với tool đang nằm ở dock mà vẫn giữ nhiệt chờ. Luôn dùng vỏ silicon cho khối nhiệt V6: đáy ốp và 2 nhánh ống gió chỉ cách khối nhiệt 2–5 mm.

## 5. Ốc vít và phụ kiện

| Vị trí | Vật tư | SL |
|---|---|---|
| Khung (ghép đầu thanh) | M6 × 20 + taro M6 đầu thanh, hoặc ke góc 3030 | ≈ 40 |
| Mọi chi tiết bắt vào rãnh 3030 | M6 × 12–16 + con trượt M6 rãnh 8 | ≈ 50 |
| Kẹp ti Y → dầm trước/sau | M6 × 12 + con trượt M6 | 4 |
| Kẹp ti Z → mặt bên trụ Z | M6 × 10 + con trượt M6 | 6 |
| Siết khe bổ đôi các kẹp ti (Y, Z) | M3 × 30 (kẹp Y) / M3 × 16 (kẹp Z) + ốc cấy nóng M3 | 4 + 6 |
| Kẹp ti X trong khớp XY | M3 × 25 nằm ngang + ốc cấy nóng M3 | 4 |
| Kẹp vòng bi khối vòng bi Y | M3 × 16 + ốc cấy nóng M3 | 4 |
| Khớp XY → khối vòng bi Y | M3 × 16 vặn ngược từ dưới lên + ốc cấy nóng M3 ở khối | 8 |
| Trục idler khớp XY | M3 × 30 + ốc cấy nóng M3 ở mặt dưới tấm PL1 | 4 |
| Vòng bi X → nôi xe X | Dây rút 3,6 × 150 | 4 |
| Idler góc sau | M3 × 40 + ống đệm Ø6 + ốc cấy nóng M3 | 2 |
| Idler trước | M3 × 25 + ốc cấy nóng M3 | 2 |
| Động cơ XY | M3 × 10 | 6 |
| Bi thép 6 mm | Dán keo epoxy vào hốc trên xe X | 3 |
| Chốt thép 3 × 10 (khớp Maxwell) | Ép hoặc dán vào rãnh mặt trước tấm tool, 6 chốt mỗi tool | 24 |
| Trục khóa | Phôi Ø6 × 40 cắt còn 27 mm theo CAD + chốt 3 × 20 ép ngang (khoan lỗ 3 xuyên trục) + 2 vòng bi F686ZZ | 1 bộ |
| Servo DS3218 → xe X | 4 vít tự ren M3 × 10 | 4 |
| Moay-ơ khóa | 2 vít M3 đầu côn 90° vào horn nhôm + 1 vít trí M3 × 8, tarô trực tiếp | 3 |
| Quạt 5015 → xe X | 2 vít tự ren M3 × 20 qua tai dày 15 mm, ăn vào xe 5 mm | 2 |
| Ống gió → đáy tấm xe X | M3 × 16 tự ren, từ dưới lên, đầu chìm | 2 |
| Mặt nạ xe X → 2 đế servo | M3 × 8 bên trái và M3 × 12 bên phải, nằm ngang | 2 |
| Tấm khuếch tán logo → mặt đen qua vỏ xanh | M2 × 8 tự ren, từ trong ra | 2 |
| Cảm biến LJ12A3-4 | 2 đai ốc M12 kèm cảm biến | 1 |
| Orbiter → tấm tool | M3 × 12 từ dưới lên qua 2 tai ngàm, đầu chìm | 8 |
| Kẹp V6 | M3 × 30 + đai ốc trong khe | 8 |
| Ốp tool → đáy ngàm V6 | M3 × 10 từ dưới lên + ốc cấy nóng M3 | 8 |
| Quạt 3010 → hốc sau ốp tool | M2,5 × 16 tự ren | 16 |
| EBB36 → sau động cơ Orbiter | 2 vít M3 dài qua tai động cơ + cột đệm 8 mm (theo bộ EBB36) | 8 + 8 |
| Ốp góc khung → rãnh 3030 | M6 × 12 đầu tròn + con trượt M6 | 16 |
| Nắp che động cơ XY → khối góc | M3 × 8 + ốc cấy nóng M3 | 4 |
| Tay dock → dầm dock | M6 × 12 + con trượt M6 | 8 |
| Công tắc X, Y | M2 × 10 tự ren (vít vào từ phía sau xe X / phía trong máy) | 4 |
| Gá công tắc Y → trụ trước-trái | M6 × 12 + con trượt M6 | 2 |
| Kẹp que đỡ dây → mặt sau dầm sau trên | M6 × 12 + con trượt M6; M3 × 8 tự ren khóa que | 5 + 5 |
| Gá cuộn → mặt ngoài dầm cạnh phải | M6 × 12 + con trượt M6 | 8 |
| Trục cuộn | Bulông M8 × 100 ren lửng, đầu chìm trong hốc gá | 4 |
| Vòng chặn trên trục | M3 × 12 + đai ốc M3 | 4 |
| Chốt dock 4 × 25 | Ép vào lỗ 3,9 mm, sâu 15 mm | 8 |
| Xe Z → nắp ổ Z (kẹp LM12LUU) | M3 × 16 + ốc cấy nóng M3 ở nắp | 12 |
| Thanh 2020 → xe Z | M5 × 10 + con trượt M5 rãnh 6, cộng 1 M5 dọc trục | 9 |
| Đai ốc T8 → xe Z | M3 × 12 + đai ốc | 12 |
| Gá động cơ Z | M3 × 8 vào động cơ, M6 × 12 + con trượt vào dầm dưới | 12 + 6 |
| Tấm điện tử → mặt sau khung | M6 × 20 + con trượt M6 + ống đệm in 6 mm | 6 |
| Nắp nguồn, kẹp nguồn, hộp board → tấm | M3 × 12 + long đền + đai ốc (đai ốc ở mặt trong tấm) | ≈ 12 |
| Board, Pi → tấm | Cột đồng M3 × 6 + vít M3 × 6 | 8 + 16 |

Ốc cấy nóng M3 (M3 × 5 × 4) ép vào PETG bằng mỏ hàn ở khoảng 220 °C.

## 6. Thứ tự lắp gợi ý

1. Ghép khung, đo 2 đường chéo mỗi mặt (lệch dưới 0,5 mm). Lắp dầm dock và các trụ Z.
2. Ép mọi ốc cấy nóng trước (khối vòng bi Y, khớp XY gồm cả 2 ốc ở mặt dưới tấm PL1, kẹp ti, nắp ổ Z). Ép LM12LUU vào 2 khối vòng bi Y, xỏ vào 2 ti Y, đặt ti vào 4 kẹp và bắt kẹp lên dầm trước/sau (M6 + lưỡi khóa vào rãnh). Siết vít khe kẹp ti, chưa siết kẹp vòng bi. Đẩy 2 khối vòng bi Y ra trước rồi ra sau, phải trượt nhẹ suốt hành trình; nếu nặng ở một đầu, nới M6 kẹp đầu đó cho ti tự căn.
3. Lắp 4 idler khớp vào 2 khớp XY. Xỏ 2 LM10LUU lên 2 ti X, cắm 2 ti vào 2 khớp (ngập 14 mm, đầu ti phẳng mặt x = 30 trong hộp), siết 4 vít kẹp ti X. Đưa cả gantry lên, bắt 8 vít M3 × 16 từ dưới lên khối vòng bi Y. Sau đó mới siết 4 vít kẹp vòng bi Y. Kiểm tra gantry trượt êm và vuông (đo 2 khớp cách dầm trước bằng nhau).
4. Lắp khối góc sau, động cơ XY, idler góc; treo khối idler trước. Đi curoa A và B, để chùng đến khi đã kẹp đầu dây trên xe.
5. **Xe X**:
   - Ép 2 vòng bi F686 vào lỗ Ø13. Xỏ trục khóa (đã ép chốt 3 × 20) từ mặt khớp ra trước.
   - Dán 3 bi thép bằng epoxy. Đặt xe úp mặt khớp lên một tấm kính khi keo khô để 3 bi cao bằng nhau.
   - Đo lại chiều dài trục trên cụm thực trước khi cắt. Trong CAD, trục từ y = −15 đến +12 mm, tâm chốt ngang cách đầu phía tool 2,5 mm. Đưa servo về 0° khi chưa gắn tải. Tarô M3 lỗ Ø2,6 ở moay-ơ, bắt moay-ơ lên horn bằng hai vít đầu côn chìm, chọn chiều dài theo chiều dày horn thật. Lắp servo với chốt khóa dựng đứng và lỗ vít trí quay xuống. Siết vít trí từ dưới trước khi lắp quạt. Kiểm tra vít nằm gọn trong đĩa và cụm quay không cạ. Đánh dấu trục và moay-ơ để kiểm tra trượt sau nhiều chu kỳ. Nếu ren tuôn hoặc trục trượt thì dừng thử.
   - Bắt quạt 5015 (2 vít chéo), ống gió (2 vít M3 × 16 từ dưới lên đáy tấm) và cảm biến. Để riêng vỏ trước, hạ xe từ trên xuống để 2 nôi úp lên 2 vòng bi X (2 vòng bi đặt thẳng hàng theo X). Luồn 2 dây rút cho mỗi ổ qua khe 2 bên (ổ sau đi qua đường hầm dưới khối kẹp curoa), siết vừa tay rồi cắt đuôi. Kẹp đầu dây đai và căng bằng khối idler trước. Trượt tay qua hết hành trình trước khi lắp mặt nạ.
   - Dùng dây rút rộng 2,5 mm qua hai khe bên phải để giữ bó dây. Luồn dây qua khe đáy (x từ −18 đến −8 mm trong hệ khớp). Thử ráp khô tấm khuếch tán v1.6 để kiểm tra khe hở 0,15 mm mỗi bên cầu chữ B và O trước khi dán LED.
   - Đặt mặt đen từ ngoài vào vỏ xanh, luồn hai trụ Ø5,2 phía trên và hai chốt Ø3 phía dưới qua lỗ tương ứng. Khe hở mỗi bên là 0,25 mm. Dùng lại tấm khuếch tán v1.6. Nếu nâng cấp từ v1.5 thì cần in tấm mới có chữ dài hơn.
   - Ráp thử giáp menpō trên mặt đen, căn sống mũi theo tâm chữ và hai mắt. Dán bằng keo tương thích PETG tại các vùng đặc ở chân mày, má và viền cằm. Không để keo tràn vào khe hút. Đợi keo đóng rắn theo hướng dẫn của nhà sản xuất.
   - Dán đoạn LED WS2812B (3 bóng) vào hốc sau tấm khuếch tán. Đưa tấm từ trong ra để chữ xuyên cả hai lớp, siết đều hai vít M2 × 8 vào trụ mặt đen. Kiểm tra mép dưới có rung khi quạt chạy hay không. Nếu cần cố định vĩnh viễn, có thể tán nóng hai đầu chốt từ trong sau khi thử lắp. Khi đó việc tháo mặt đen sẽ phải cắt đầu tán. Đi 3 dây LED theo cáp xe X, rồi bắt mặt nạ vào 2 đế servo.
6. **Tool** (làm cho từng tool):
   - Ép 6 chốt 3 × 10 vào rãnh mặt trước (chốt nằm sát nhau theo cặp, nửa chìm).
   - Lắp V6 + kẹp. Đặt Orbiter lên mặt ngàm (ống PTFE của V6 lọt vào lỗ đáy Orbiter), bắt 2 vít M3 × 12 từ dưới lên qua 2 tai.
   - Bắt quạt 3010 vào hốc sau ốp tool (mặt nhãn quay vào trong để quạt thổi về trước), rồi bắt ốp lên đáy ngàm bằng 2 vít từ dưới. Ốp số 1–4 ứng với dock T0–T3.
   - Bắt EBB36 sau động cơ Orbiter với cột đệm 8 mm.
   - Đặt ID CAN cho EBB36 (Katapult + Klipper, mỗi board có UUID riêng).
7. **Dock**: ép 2 chốt 4 × 25 vào mỗi tay dock. Thả hai vít M6 × 12 nằm ngang qua cửa trên rồi đẩy về phía bích, siết bằng lục giác chữ L đầu ngắn. Dùng tool đầu tiên để canh: đưa xe X (đã khóa tool) lùi tới Y dock, trượt tay dock cho chốt vào đúng 2 tai rồi siết.
8. Lắp 3 cụm Z: xỏ LM12LUU vào ti Z, đặt ti vào 2 kẹp và bắt kẹp vào mặt bên trụ (kẹp dưới z 50–64, kẹp trên z 366–380). Bắt gá động cơ Z. Đặt khung bàn 2020 đã cắm sẵn 3 xe Z, úp 3 nắp ổ từ phía trụ và siết 12 vít M3 từ phía trong máy. Lắp 3 cột đỡ và tấm bàn.
9. Khoan tấm mica (đánh dấu theo chi tiết thật), lắp nguồn, SSR, board, bắt tấm vào mặt sau khung, đi dây 220 V **trước** khi đóng `psu_cap`. Nối đất vào cả cực FG nguồn, khung nhôm và tấm nhôm bàn.
10. Thanh đỡ dây và giá cuộn:
    - Bắt 5 kẹp que vào mặt sau dầm sau trên, cắm que, siết vít khóa.
    - Xỏ bulông M8 × 100 qua 4 gá cuộn (đầu bulông nằm trong hốc lục giác), bắt gá thấp vào dầm cạnh giữa và gá cao vào dầm cạnh trên bên phải, tâm ở y 117,5 / 327,5 (thấp) và 222,5 / 432,5 (cao).
    - Luồn sợi từ cửa bên cột qua phễu vào ống PTFE. Ép vòng bi từ mặt vát vào 8 hub. Lần lượt xỏ vào trục: hub, cuộn, hub, vòng chặn; siết vít M3 của vòng chặn.
    - Đi ống PTFE và cáp CAN của từng tool lên đầu que tương ứng, buộc dây rút, thả xuống tool. Cho xe X chạy tay tới 4 góc và vào 2 dock ngoài cùng để chỉnh độ dài dây.
11. Lắp công tắc X lên tai xe X, gá công tắc Y lên trụ trước-trái. Bấm tay từng công tắc, xem `QUERY_ENDSTOPS` đổi trạng thái.
12. Ốp trang trí: bắt 8 ốp góc (ốp dưới lắp trước chân máy), 2 nắp che động cơ XY, cắt nẹp PVC che các rãnh ngoài còn trống.
13. Chạy thử: home (Y trước, X sau, rồi Z bằng cảm biến), chạy `CALIBRATE_BED`, thử đổi tool bằng tay ở tốc độ thấp. Sau đó mới chỉnh offset từng tool.

## 7. Những chỗ cần kiểm lại trên linh kiện thật

Mô hình dùng kích thước danh nghĩa. Khi có hàng, đo rồi sửa `config.scad` hoặc file chi tiết trước khi in:

- **Orbiter 2.0 clone**: kích thước đã lấy từ STEP chính hãng: 2 lỗ M3 ở đáy cách nhau 37 mm, thẳng hàng với đường sợi, lệch −19,44 / +17,56 mm so với đường sợi (`ORB_MOUNT` trong `lib/vitamins.scad`). Hàng clone có thể lệch; đo rồi sửa `ORB_MOUNT`, in thử 1 tấm tool trước khi in đủ 4.
- **V6 clone**: chiều dài từ đỉnh đến đầu béc (62,3 mm), rãnh ngàm 16 / 12 / 16 mm, khối nhiệt 16 × 23 lệch về phía sau. Mô hình V6 là bản cộng đồng, khớp số liệu E3D.
- **Servo DS3218**: theo mô hình cộng đồng, lỗ tai cách 49,5 × 10, trục lệch 10,4 mm khỏi tâm thân, đỉnh horn tròn cao hơn mặt thân 10,5 mm (`SV_TOP`, `SV_HOLES`, `HUB_Y` trong `carriage.scad`). Moay-ơ `lock_hub` cần khớp với horn thật.
- **Vòng bi F686ZZ**: 6 × 13 × 5, bích Ø15.
- **Bi thép 6 mm và chốt 3 × 10**: dung sai lỗ chốt. Chốt phải nằm chặt, không lắc.
- **Quạt 5015**: lỗ bắt và miệng thổi lấy theo mô hình Voron (miệng 20 × 15, không nhô khỏi thân). Hãng khác có thể khác; sửa `BL_HOLES`, `IN_X`, `IN_Z` trong `carriage.scad`.
- **EBB36**: 2 lỗ cách 43,84 mm, trùng tai động cơ LDO 36STH20. Cột đệm 8 mm là giả định (đủ cho chân hàn mặt sau); bộ EBB36 thật có thể kèm cột khác, khi đó đuôi tool dài thêm, kiểm lại `dock` và `rear`.
- **Đoạn LED WS2812B**: loại 60 bóng/m, rộng 10 mm, cắt 3 bóng (50 mm). Hốc tấm khuếch tán 51 × 10,6 × 3,2.
- **Vòng bi LM10LUU / LM12LUU**: OD 19 / 21, dài 55 / 57. Hàng rẻ dung sai OD ±0,1; in thử 1 kẹp khối vòng bi Y và 1 nôi xe X trước. Nếu ổ lỏng trong nôi xe X, thêm 1 lớp băng keo nhôm.
- **Ti trượt**: đo đường kính thật (ti rẻ hay hụt 0,01–0,03). Lỗ kẹp in Ø10,15 / Ø12,15, khe bổ đôi 1,5 mm bù được sai số này. Ti Y cắt 488 (khoảng giữa 2 dầm là 490), sai số cắt ±1 vẫn lắp được.
- **Cuộn nhựa**: mô hình dùng cuộn 1 kg 200 × 65, lỗ 53. Hub côn vừa lỗ 48–57 mm. Bulông 100 đủ cho cuộn rộng tới khoảng 68 mm; cuộn rộng hơn thì dùng bulông M8 × 110. Cuộn cạnh nhau cách 105 mm theo Y nhưng lệch 180 mm theo chiều cao, nên cuộn đường kính tới khoảng 205 mm vẫn không chạm. Cuộn bìa cứng hoặc lỗ khác cỡ thì kiểm lại hub.
- **Que sợi thủy tinh**: Ø4 dài 500. Que mềm quá thì bó dây chạm bàn khi tool ở góc trước; cứng quá thì kéo tool lệch. Thử với 1 tool trước.
- **Công tắc hành trình KW10 / SS-5GL**: thân 20 × 6,4 × 10,2, 2 lỗ cách 9,5 mm cao 2,9 mm từ đáy (`SW_HOLES` trong `lib/vitamins.scad`), cần gạt thẳng cao 3,5 mm khi tự do. Hàng khác cỡ thì sửa ở đó; nếu cần gạt khác chiều cao thì điểm tác động đổi theo, phải đo lại `position_endstop`.
- **Động cơ Z liền vít**: chiều dài vít 300 và vị trí mặt bích. Đai ốc T8: bích Ø22, 4 lỗ trên vòng Ø16.
- **Con trượt 3030**: loại rãnh 8, ren M6. Bản v2 không còn vít M3 vào rãnh nhôm.
- **Nguồn LRS-350-24**: 215 × 115 × 30 mm. **Ổ AC-01**: lỗ khoét 27,5 × 47,5 mm. **Octopus Pro**: 160 × 100 mm, lỗ bắt khoan theo board thật.

Nên in thử trước `x_carriage`, 1 `tool_plate` và 1 `dock_hood`, lắp với servo và linh kiện thật, thử khóa/mở vài chục lần. Đây là cụm có dung sai chặt nhất và quyết định độ chính xác khi đổi tool.

## 8. Mô hình linh kiện thật (STEP)

STEP tải từ hãng và cộng đồng, chuyển sang STL bằng `scripts/step2stl.py`. Script chia lưới từng khối, hợp thành một lưới kín bằng manifold3d để OpenSCAD dùng được trong kiểm va chạm. `cad/lib/stock.scad` đặt mỗi STL vào đúng hệ toạ độ của mô hình đơn giản cùng tên trong `vitamins.scad`. Các file STEP chỉ dùng tham khảo, không phân phối lại.

| STL (`cad/stock/`) | Linh kiện | Nguồn STEP | Ghi chú |
|---|---|---|---|
| `orbiter2.stl` | Orbiter 2.0 | orbiterprojects.com, mockup chính hãng (CC BY-NC-SA) | Bỏ động cơ 36STH17 có sẵn (`--exclude LDO_36STH17`) |
| `ldo_36sth20.stl` | Động cơ LDO 36STH20 | PrintersForAnts/Voron-Construct | |
| `ebb36.stl` | BTT EBB36 CAN V1.1/V1.2 | bigtreetech/EBB, chính hãng | Cột đệm cắt còn 8 mm (`--zmin -8`) |
| `e3d_v6.stl` | E3D V6 1,75 | RazorSh4rk/Rudy (cộng đồng) | Không có vỏ silicon, heater, nhiệt trở |
| `fan_5015.stl` | Quạt sên 5015 | Voron-Construct | |
| `fan_3010.stl` | Quạt 3010 | therick0996/voron-construct | |
| `servo_ds3218.stl` | Servo DS3218 | elpimous/yellow_robot (cộng đồng) | Có horn tròn 20 mm |
| `lj12a3.stl` | Cảm biến LJ12A3-4-Z | teone81/anycube (cộng đồng) | Mô hình đơn giản |

Chuyển lại (cần venv có `gmsh`, `manifold3d`, `numpy`):

```bash
python3 -m venv /tmp/stepenv && /tmp/stepenv/bin/pip install gmsh manifold3d numpy
/tmp/stepenv/bin/python scripts/step2stl.py "Orbiter v2.0 mockup.step" cad/stock/orbiter2.stl --size 2 --exclude LDO_36STH17 --exclude Ball --simplify 0.05
/tmp/stepenv/bin/python scripts/step2stl.py ebb36_can_v1.1.step cad/stock/ebb36.stl --size 3 --simplify 0.1 --zmin -8
```

Script in bounding box sau khi chuyển; nếu đổi sang STEP khác thì đo lại gốc toạ độ và sửa phép đặt trong `stock.scad`.

