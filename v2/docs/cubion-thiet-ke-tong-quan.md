# Cubion XL v2: thiết kế tổng quan (ti trượt φ10/φ12, tháo lắp theo mô-đun, khổ in 235, 4 tool)

Bản v2 thay toàn bộ ray MGN12 bằng ti trượt tròn và vòng bi LM, và chia máy thành các cụm tháo được nguyên khối bằng 1–2 cỡ lục giác. Bản v1.7 vẫn nằm nguyên ở thư mục gốc của dự án (`cad/`, `docs/`, `preview/`); thư mục `v2/` là bản này, chạy độc lập. Trước khi tách v2, toàn bộ v1.7 được sao lưu tạm ở `/tmp/cubion-v1.7-before-v2-backup.tgz`.

![Xe X v2 trên 2 ti φ10, nôi vòng bi hở phía dưới](images/x-rods-carriage.png)

Những gì đổi so với v1.7:

- **Trục X**: 2 ti φ10 × 370 nằm ngang, cách nhau 29 mm theo Y, thay thanh 3030 dài 342 và ray MGN12 300. Xe X treo trên 2 vòng bi LM10LUU đặt trong 2 nôi hở phía dưới, giữ bằng dây rút.
- **Trục Y**: 2 ti φ12 × 488 nằm sát mặt trong 2 dầm cạnh trên, ngang tâm dầm (x = 44 và 416, z = 550). Mỗi bên 1 khối vòng bi Y in (`y_block`) giữ 1 LM12LUU và bắt xuống khớp XY bằng 4 vít M3 như block MGN cũ.
- **Trục Z**: mỗi cụm 1 ti φ12 × 330 song song trụ 3030, 1 LM12LUU kẹp giữa xe Z và nắp (`z_bearing_cap`).
- **Kẹp ti**: mọi đầu ti nằm trong kẹp bổ đôi in (khe + 1 vít M3 vào ốc cấy nóng), không ép chặt. Nới 1 vít là rút được ti.
- **Ren**: các đai ốc giấu trong khớp XY đổi thành ốc cấy nóng M3.

Béc, đầu dò, curoa, 4 dock, vùng in, khung nhôm (trừ thanh X) và cấu hình Klipper giữ nguyên tọa độ, vì tâm ti X đặt trong vùng thanh 3030 cũ và khối vòng bi Y giữ đúng mặt bắt của block MGN cũ. Tổng nhựa tăng khoảng 250 cm³ (thêm khối vòng bi, kẹp ti, nắp ổ Z). Gá động cơ Z có một lỗi từ v1.7 được sửa ở bản này: gân tam giác ăn vào thân động cơ khoảng 234 mm³.

Lịch sử trước v2: Cubion XL thay thế bản Cubion 120 (v0.7). Bản v1.1 giảm từ 8 xuống 4 tool và dời điện tử ra mặt sau. Bản v1.2 thu khổ in từ 300 xuống **235 × 235 × 235**, khung còn 460 × 550 × 565 mm. Bản v1.3 ghép mô hình linh kiện thật (STEP của Orbiter, EBB36, V6, servo, quạt, cảm biến), làm lại ngàm Orbiter theo lỗ bắt thật, thêm ốp tool kiểu Rat Rig có số, ống gió 2 nhánh và logo phát sáng trên mặt nạ xe X. Các bản cũ đã sao lưu ở `/tmp/cubion-v0.7-backup.tgz` (bản 120), `/tmp/cubion-xl8-backup.tgz` (XL 8 tool) và `/tmp/cubion-xl4-300-backup.tgz` (4 tool, khổ 300) và `/tmp/cubion-xl4-235-prestep-backup.tgz` (v1.2, trước khi ghép STEP), gồm cad, docs, preview, scripts. Đây chỉ là bản lưu tạm: máy khởi động lại là mất, nên chép ra chỗ khác nếu còn cần.

Thứ tự ưu tiên vẫn giữ: **chi phí → chất lượng in → gọn → êm → tốc độ**. Chi tiết in bằng PETG đen và xanh lá trên máy 255 × 255 × 255 có sẵn.

![Lắp ráp, nhìn trước](images/assembly-front-iso.png)

## 1. Tóm tắt quyết định

| Hạng mục | Chọn | Lý do |
|---|---|---|
| Vùng in | 235 × 235 × 235 mm | Theo yêu cầu. Bàn 235 là cỡ phổ biến, dễ mua tấm nhiệt và tấm PEI |
| Khung | Nhôm định hình 3030, 460 × 550 × 565 mm | 3030 đủ cứng mà vẫn rẻ. Ốc M6 + con trượt rãnh 8. Bề ngang 460 là mức tối thiểu cho hành trình X 235 cộng bề rộng xe X |
| Chuyển động XY | CoreXY, cụm XY treo dưới 2 dầm cạnh trên (giống v0.7) | Đã kiểm chứng ở bản 120. Mặt trên khung phẳng |
| Dẫn hướng (v2) | Ti trượt + vòng bi LM: X 2 × φ10 × 370 (LM10LUU), Y 2 × φ12 × 488 (LM12LUU), Z 3 × φ12 × 330 (LM12LUU) | Rẻ hơn ray MGN, có ở mọi shop. X nhẹ để xe chạy êm; Y và Z chỉ đỡ 2 đầu nên dùng φ12 cho ít võng |
| Trục Z | 3 động cơ liền vít T8 300, mỗi cụm 1 ti φ12 + LM12LUU | Bàn đỡ ở 3 điểm nên Klipper tự cân bàn (`Z_TILT_ADJUST`), không cần vít cân tay |
| Tháo lắp (v2) | Mô-đun: gantry, xe X, từng cụm Z, bàn, tấm điện, giá cuộn tháo nguyên khối. Ti giữ bằng kẹp bổ đôi, ren dùng ốc cấy nóng | Bảo trì không phải tháo khung. Không tốn thêm tiền |
| Đổi tool | 4 tool xếp **một hàng ở mặt sau**, dock treo trên một dầm 3030 riêng | 4 dock nằm gọn trong hành trình X nên không làm khung rộng thêm. Mọi tool lấy và trả theo cùng một kiểu di chuyển |
| Mỗi tool | Orbiter 2.0 clone + V6 clone + quạt 3010 + board CAN EBB36, ốp xanh vát góc có số 1–4 | Đùn trực tiếp, nhẹ. Mỗi tool chỉ cần 1 dây 4 lõi |
| Khớp tool | Khớp động học Maxwell: 3 bi thép 6 mm trên xe X, 3 cặp chốt thép 3 × 10 trên tool | Tool về đúng một vị trí mỗi lần gắn, linh kiện rẻ |
| Khóa tool | Servo DS3218 xoay một trục 6 mm có chốt ngang đi 90°. Chốt leo lên 2 dốc trong tấm tool, ép tool vào 3 bi | Đúng yêu cầu khóa bằng servo. Không dùng lò xo hay nam châm |
| Làm mát mẫu | 1 quạt 5015 **gắn cố định trên xe X**, dùng chung cho mọi tool, ống gió 2 nhánh thổi vào béc từ 2 bên | Theo yêu cầu. Tool nhẹ và rẻ hơn. Thổi 2 bên (kiểu Rat Rig, Stealthburner) làm nguội đều hơn thổi 1 phía |
| Cảm biến Z | LJ12A3-4 (cảm ứng) trên xe X | Rẻ, dùng chung cho cả 4 tool. Mỗi tool bù Z riêng |
| Home X, Y | 2 công tắc hành trình cần gạt: X trên mép phải xe X (home X max), Y trên trụ trước-trái (home Y min) | Đổi tool cần XY lặp lại chính xác. Công tắc cơ ổn định hơn home sensorless |
| Đỡ dây | 5 que sợi thủy tinh Ø4 × 500 cắm trên dầm sau trên, nghiêng ra trước 15°: 4 que cho 4 tool, 1 que cho cáp xe X | Rẻ, nhẹ. Que cong theo khi tool chạy nên dây và ống PTFE luôn được nâng, không quệt vào bàn |
| Giá cuộn nhựa | 4 cuộn 1 kg ở mặt ngoài bên phải, mỗi cuộn 1 gá riêng, trục là bulông M8 × 100, hub có vòng bi 608. Mặt cuộn song song mặt bên máy, xếp so le 2 thấp 2 cao | Chỉ nhô ra khoảng 100 mm. Thay cuộn chỉ cần tháo 1 vòng chặn |
| Cân bàn tự động | Home Z bằng cảm biến, `Z_TILT_ADJUST` với 3 động cơ Z độc lập, rồi `BED_MESH_CALIBRATE` | Không có vít cân tay. Máy tự chỉnh bàn phẳng với trục XY và đo độ cong mặt bàn |
| Điện tử | Octopus Pro + Raspberry Pi 4 + Klipper, CAN bus tới 4 tool. Nguồn và board gắn **mặt ngoài phía sau** | Octopus Pro đủ driver cho XY và 3 Z. Board chạy được chế độ cầu USB–CAN nên không phải mua thêm U2C |
| Bàn | Nhôm đúc 245 × 245 × 8, tấm nhiệt silicon 235 × 235 220 V qua SSR | Nguồn 24 V không phải gánh bàn |

## 2. Kích thước

| Mục | Giá trị |
|---|---|
| Khung 3030 | 460 (R) × 550 (S) × 565 (C) mm, chân cao thêm 10 mm |
| Toàn máy | ≈ 560 × 605 × 575 mm. Giá cuộn ở **mặt ngoài bên phải** thêm khoảng 100 mm bề ngang, cụm điện tử ở **mặt ngoài phía sau** thêm khoảng 55 mm chiều sâu. Cuộn tầng trên cao tới z ≈ 695, đầu que đỡ dây ở z ≈ 1060 |
| Vùng in (toạ độ khung) | X 112,5–347,5, Y 150–385, Z 0–235 |
| Hàng dock | 4 tool, tâm cách nhau 60 mm, X 140, 200, 260, 320. Mặt khớp ở Y = 438 |
| Hành trình xe X | Cơ khí 93–359 (bên phải dừng ở công tắc X), giới hạn mềm 104–356. Cả 4 dock nằm trong vùng này |
| Hành trình bàn | Mặt bàn từ 367,7 (chạm béc) xuống 127,7, tức 240 mm |

So với bản 4 tool khổ 300 (toàn máy ≈ 620 × 670 × 640): nhỏ hơn khoảng 60 mm mỗi chiều. Khung giảm đúng 65 mm theo Y và Z, 60 mm theo X, vì mọi khoảng hở cơ khí (đường an toàn, hàng dock, cụm XY) giữ nguyên, chỉ phần hành trình co lại. So với bản 8 tool (≈ 915 × 620): hẹp hơn khoảng 355 mm.

Khung cao 565 mm vì phải chứa hành trình bàn 240 mm, phần tool thò xuống dưới xe X khoảng 80 mm, cụm XY và hàng dock ở trên. Chiều sâu 550 mm do hành trình Y 235, hàng tool dày khoảng 75 mm ở mặt sau và đường đi an toàn trước hàng tool quyết định, không phụ thuộc số tool.

## 3. Khung 3030

| Thanh | Dài (mm) | SL |
|---|---|---|
| Dầm cạnh trên/dưới (theo Y) | 550 | 4 |
| Trụ góc | 485 | 4 |
| Dầm trước/sau trên/dưới và dầm dock (theo X) | 400 | 5 |
| Dầm cạnh giữa (z = 400, đỡ đầu trên trụ Z trái/phải) | 490 | 2 |
| Trụ Z trái/phải | 350 | 2 |
| Trụ Z sau (giữa mặt sau, từ dầm dưới lên dầm dock) | 421 | 1 |

Tổng khoảng 8,3 m thanh 3030 (v2 bỏ thanh X 342). Ghép đầu thanh bằng vít M6 vào lỗ tâm đã taro, hoặc dùng ke góc 3030. Khung bàn dùng 2020: 1 thanh 350 và 1 thanh 260.

Nhiều xưởng nhôm nhận cắt theo kích thước với giá rẻ. Nên đặt cắt sẵn và taro M6 hai đầu cho trụ góc, dầm giữa và trụ Z.

## 4. Chuyển động

### XY (CoreXY)

- 2 ti Y φ12 × 488 nằm giữa dầm trước và dầm sau, hở 1 mm mỗi đầu, sát mặt trong dầm cạnh trên (tâm x = 44 / 416, z = 550). Mỗi đầu ti nằm trong 1 kẹp `y_rod_clamp` bắt vào dầm trước/sau bằng 1 vít M6 + lưỡi khóa vào rãnh. Khoảng tự do giữa 2 kẹp là 458 mm (ti ngập 15 mm trong mỗi kẹp); ti võng khoảng 0,08 mm ở giữa khi gantry nằm giữa (bed mesh bù được phần tĩnh).
- Khối vòng bi Y (`y_block_L/R`) ôm 1 LM12LUU bằng kẹp bổ đôi có 2 vít M3. Mặt dưới khối ở z = 522, đúng mặt bắt block MGN cũ, nên khớp XY và đường curoa không đổi.
- Khớp XY (`xy_joint_L/R`) treo dưới khối vòng bi Y bằng 4 vít M3 vặn từ dưới lên. Mỗi khớp kẹp đầu 2 ti X (lỗ xuyên tấm đầu, khe bổ đôi, 1 vít M3 × 25 nằm ngang) và giữ 2 idler.
- 2 ti X φ10 × 370 (x 45–415) nằm ngang ở z 483 (trước) và 479 (sau), cách nhau 29 mm theo Y, chiếm đúng chỗ thanh 3030 cũ. Mỗi ti ngập 14 mm trong mỗi khớp. Ti võng khoảng 0,03 mm dưới xe X + tool. Trong preview, chọn **Xem 2 ti X trên xe** để nhìn cận.
- Động cơ XY là NEMA17 thân 48 mm ở 2 góc sau, treo dưới khối góc (`motor_mount_L/R`). Idler trước nằm trong `front_idler_L/R`, có lỗ dài 3 mm để căng curoa.
- Curoa GT2 6 mm chạy 2 tầng: A ở z = 498, B ở z = 512.

### Z

- 3 cụm ở trái, phải và sau. Mỗi cụm có 1 ti φ12 × 330 (z 50–380) song song trụ 3030 đứng, cách mặt trụ 14,5 mm, giữ bởi 2 kẹp `z_rod_clamp` (trên, dưới) ôm mặt bên trụ bằng 1 vít M6. Bên dưới là động cơ liền vít T8 300. Xe Z in (`z_carriage`) và nắp `z_bearing_cap` kẹp 1 LM12LUU bằng 4 vít M3, nối vòng bi với khung bàn.
- Kẹp trên ở cụm sau thấp hơn đáy ốp tool trong dock 7 mm, vì vậy ti Z dài 330 chứ không phải 350.
- Khung bàn 2020 hình chữ T: thanh ngang 350 nối cụm trái với cụm phải, tay 260 về cụm sau. 3 cột nhôm đỡ tấm bàn.
- Bàn đỡ ở 3 điểm, mỗi điểm 1 động cơ, nên Klipper tự chỉnh nghiêng bằng `Z_TILT_ADJUST`. Mỗi xe Z chỉ chạy trên 1 ti, chống xoay nhờ 2 cụm còn lại; độ nghiêng `Z_TILT_ADJUST` chỉnh (vài phần mười mm trên 300 mm) nằm trong khe hở của LM12LUU.

### Tháo lắp theo mô-đun (v2)

| Cụm | Cách tháo | Dụng cụ |
|---|---|---|
| Mặt nạ xe X | 2 vít M3 ngang vào 2 đế servo | Lục giác 2,5 |
| Xe X (kèm servo, quạt, cảm biến, ống gió) | Tháo mặt nạ, nhả 2 đầu curoa, cắt 4 dây rút vòng bi, nhấc xe lên 10 mm rồi kéo lùi ra sau 45 mm. Vòng bi ở lại trên ti | Lục giác 2,5, kìm cắt |
| Cả gantry (2 khớp, 2 ti X, xe X) | Nhả curoa, nới 8 vít M3 từ dưới khớp lên khối vòng bi Y, hạ gantry xuống. Khối vòng bi Y ở lại trên ti | Lục giác 2,5 |
| Ti Y | Nới vít M3 kẹp ở 2 đầu và 2 vít kẹp khối vòng bi, rút ti ra sau | Lục giác 2,5 |
| Bàn in (khung 2020, cột, tấm nhôm) | Nới 12 vít M3 của 3 nắp ổ Z, kéo bàn vào trong. Vòng bi và ti Z ở lại | Lục giác 2,5 |
| Cụm Z | 2 vít M6 kẹp ti, 2 vít M6 gá động cơ | Lục giác 5 |
| Tool | Đổi tự động; tháo tay chỉ cần mở khóa servo | — |
| Tấm điện tử, giá cuộn | 6 vít M6 tấm điện, 2 vít M6 mỗi gá cuộn | Lục giác 5 |

Kiểm `x_lift` trong CAD xác nhận đường nhấc xe X 10 mm rồi lùi 45 mm không chạm ti và vòng bi.

## 5. Cơ cấu đổi tool

![Cụm đổi tool](images/toolchanger-closeup.png)

### Xe X (`x_carriage`)

- Phía trên tấm xe có 2 nôi vòng bi dài 59 mm, hở phía dưới: nôi trước ở y −50, z +37 và nôi sau ở y −21, z +33 (hệ khớp). Mỗi nôi giữ 1 LM10LUU bằng 2 dây rút rộng 3,6 mm luồn qua khe 2 bên ổ. Trọng lượng xe ép nôi xuống vòng bi, dây rút chỉ giữ chiều lên. Mặt khớp quay về phía sau.
- Trên mặt khớp có 3 bi thép 6 mm dán keo vào hốc, xếp thành tam giác: 2 bi trên ở (±19, +13) và 1 bi dưới ở (0, −26), tính từ tâm khóa.
- Ở giữa là trục khóa thép 6 mm quay trên 2 vòng bi F686, đầu trục có chốt ngang 3 × 20.
- Servo DS3218 nằm phía trước tấm, đồng trục với trục khóa. Moay-ơ in (`lock_hub`) nối horn nhôm của servo với trục và khóa trục bằng vít trí M3 × 8. Hai vít M3 đầu côn chìm vào đĩa để nhường khoảng quay. Phải thử độ giữ ren PETG và độ lặp lại khi khóa trước khi vận hành tự động.
- Quạt 5015 bắt dưới servo, mặt hút quay ra trước (hút gió qua lưới mặt nạ). Ống gió (`part_fan_duct`) là hộp chia gió nằm ngay dưới đáy tấm xe, tách 2 nhánh chạy ra sau ôm 2 bên khối nhiệt. Khe thổi ở mặt trong mỗi nhánh chúc xuống 22° vào đầu béc. Đáy ống cao hơn béc 2 mm. Khi trả tool, xe lùi ra trước, 2 nhánh trượt ra dưới ốp tool mà không chạm.
- Mặt nạ xe X (`carriage_cover`, xanh lá) che servo và quạt. Hai vai vát và phần dưới thu về phía béc. Mặt đen `intake_grille` có họa tiết trăng lưỡi liềm, hai mắt xếch, cửa hút ở má và 5 khe ngang ở hàm. Giáp xanh `menpo` tạo sống mũi, nanh và đường viền cằm. Chữ CUBION khoét xuyên kiểu stencil, phía sau là tấm khuếch tán PETG trong và 1 đoạn LED WS2812B 3 bóng: logo sáng khi máy chạy.
- Cảm biến LJ12A3-4 bắt ở cánh trái, đầu cảm biến cao hơn béc 2 mm.

### Tool (`tool_plate`, 4 cái)

- Tấm khớp dày 12 mm. Mặt trước có 3 cặp chốt thép 3 × 10 nằm hướng tâm, 2 chốt mỗi cặp cách nhau 5 mm. Mỗi bi tựa vào 2 chốt, tổng cộng 6 điểm tiếp xúc, nên tool chỉ có một vị trí nằm yên.
- Giữa tấm có lỗ hình chìa khóa dựng đứng. Phía sau lỗ là khoang Ø25 có 2 dốc cao 1,56 mm.
- Phía sau tấm: ngàm V6 liền tấm và `v6_clamp`. Orbiter 2.0 đặt lên mặt ngàm, bắt 2 vít M3 × 12 từ dưới lên qua 2 tai ở 2 đầu ngàm (đúng lỗ bắt trên mô hình Orbiter chính hãng: cách 37 mm, thẳng hàng với đường sợi). EBB36 bắt sau động cơ Orbiter với cột đệm 8 mm.
- Ốp tool (`tool_cowl_1…4`, xanh lá) ôm tản nhiệt V6, mặt trước phẳng với mặt khớp và khắc số tool giữa hai vạch nghiêng. Quạt 3010 nằm trong hốc mặt sau, thổi về trước qua tản nhiệt, gió thoát ra khe 2 bên. Tool dài khoảng 88 mm từ mặt khớp.
- Trên đỉnh tấm có 2 tai có lỗ để chốt dock cắm vào.

### Khóa servo

1. Mở khóa (0°): chốt ngang dựng đứng, lọt qua lỗ chìa khóa.
2. Xe X áp vào tool, 3 bi vào 3 cặp chốt.
3. Servo xoay 90°: chốt nằm ngang, leo lên 2 dốc phía sau lỗ, kéo tấm tool ép vào 3 bi.
4. Thiết kế có dư ép 0,3 mm. Kiểm va chạm `coupling` báo chồng 2,3 mm³ đúng ở chỗ này, và đó là cố ý. Độ đàn hồi của PETG tạo lực giữ.

### Dock (`dock_hood`, 4 cái)

- Tay dock bắt vào mặt trước dầm dock bằng 2 vít M6 + con trượt.
- Tay có 2 nhánh ôm hai bên ống PTFE của tool, mỗi nhánh mang 1 chốt thép 4 × 25. Khi tool lùi vào dock, 2 chốt cắm vào 2 tai trên tấm tool và giữ tool treo tại chỗ sau khi xe X nhả.
- Miệng lỗ chốt trên tai tool có vát, nên tool tự vào đúng tâm.

### Trình tự đổi tool (macro Klipper)

Toạ độ dưới đây là toạ độ khung. Toạ độ firmware ở mục 7.

1. Hạ bàn 2–5 mm, rút nhựa.
2. Đi nhanh tới X của dock tool đang gắn, trên đường an toàn (mặt khớp ở Y = 355, đầu phun ở Y ≈ 387).
3. Lùi chậm vào dock (mặt khớp tới Y = 438). Chốt dock cắm vào tai tool.
4. `SET_SERVO` về 0° để mở khóa, chờ khoảng 300 ms.
5. Đi chậm ra đường an toàn. Tool ở lại dock.
6. Đi ngang tới dock của tool mới rồi lùi chậm vào: bi vào chốt, chốt khóa lọt qua lỗ chìa khóa.
7. `SET_SERVO` 90° để khóa, chờ khoảng 400 ms.
8. Đi chậm ra đường an toàn (tool rút khỏi chốt dock), áp offset XYZ của tool mới, quay về điểm in.

Ở đường an toàn, mặt sau tool đang mang cách mặt trước hàng tool trong dock khoảng 10 mm. Preview web có nút đổi tool chạy đúng trình tự này, và phần **Mô phỏng in** chạy cả một bản in thật (xem mục 10).

Klipper có plugin `klipper-toolchanger` để viết các macro này. Cũng có thể tự viết `[gcode_macro T0]` đến `T3` và dùng `SET_GCODE_OFFSET`.

## 6. Điện tử

| Hạng mục | Chọn | Ghi chú |
|---|---|---|
| Mainboard | BTT Octopus Pro, 5 driver TMC2209 (A, B, Z1–Z3) | Còn dư 3 khe driver |
| Máy tính | Raspberry Pi 4 (bản 2 GB là đủ) | Klipper + Mainsail hoặc Fluidd |
| Tool | 4 × BTT EBB36 CAN | Mỗi board điều khiển động cơ Orbiter, heater, nhiệt trở và quạt 3010 |
| CAN | Octopus Pro chạy chế độ cầu USB–CAN, bus 1 Mbit/s | Một đường trục, mỗi tool rẽ một nhánh ngắn. Điện trở 120 Ω ở 2 đầu bus |
| Nguồn 24 V | Mean Well LRS-350-24 | Bàn chạy 220 V nên 350 W là đủ cho 4 hotend (40 W mỗi cái), Octopus, 4 Orbiter và servo |
| Bàn nhiệt | Tấm silicon 220 V 600–750 W, SSR-25DA, cầu chì nhiệt dán dưới bàn | |
| Servo | DS3218 (20 kg·cm), cấp 6 V từ một mạch hạ áp 24 V → 6 V loại 3–5 A | **Không** lấy nguồn 5 V của Octopus: lúc khóa, dòng servo có thể vượt 2 A |
| Cảm biến | LJ12A3-4-Z/BX (NPN, 6–36 V), cấp 24 V | Tín hiệu 24 V phải hạ áp trước khi vào chân vi điều khiển: dùng cổng probe có cách ly nếu board có, hoặc lắp diode BAT85 theo cách phổ biến cho Octopus |
| Công tắc home | 2 công tắc hành trình cần gạt loại KW10 / SS-5GL (20 × 6,4 × 10,2) | X trên xe X, đi chung cáp xe X. Y gắn khung, dây về thẳng Octopus. Nên đấu chân C–NC và khai báo `^` (kéo lên): đứt dây thì Klipper thấy công tắc đang tác động và không cho chạy, an toàn hơn đấu C–NO |

Các board đặt trên tấm mica 3 mm ở **mặt ngoài phía sau** khung (x 0–460, z 20–460), cách khung 6 mm. Tấm bắt bằng 6 vít M6 với ống đệm in dày 6 mm: 4 vít vào rãnh 2 trụ sau (z 300 và 440), 2 vít vào dầm sau dưới. Mọi vít nằm ngoài vùng hộp che nên tháo tấm không phải tháo hộp.

- **Tầng dưới** (z 45–190): nguồn LRS-350-24 nằm ngang (x 25–240, nhìn từ trước máy) với kẹp `psu_clip` và nắp cực `psu_cap` (có ổ AC-01), SSR-25DA bên cạnh (x 315–377).
- **Tầng trên** (z 203–422): Octopus Pro và Pi 4 trong hộp `board_cover` (x 122–318), quạt 6015 thổi vào board.
- Mặt lưng chỉ rộng 460 nên hai cụm xếp chồng thay vì nằm cạnh nhau.
- Tấm nằm dưới dầm dock (z 471) và hàng kẹp que đỡ dây, không vướng tool hay dây đi lên que. Dây nguồn AC, cáp động cơ Z sau và cáp CAN đều ngắn hơn khi để ở mặt sau.
- Khi kê máy, chừa khoảng 10 cm sau lưng cho quạt hộp board hút gió và cho dây nguồn.

### Dây lên xe X và tool

- **Xe X**: servo (3 dây), quạt 5015 (2 dây), cảm biến (3 dây), công tắc X (2 dây) và LED logo (5 V + dữ liệu, chung GND với servo), tổng 12 lõi. Rẻ nhất là 1 sợi cáp mềm 12 lõi chạy thẳng về Octopus, treo trên que đỡ dây ở giữa (X 230). Muốn gọn dây hơn thì thêm board CAN thứ 5 trên xe, nhưng tốn thêm tiền.
- **LED logo** cắm cổng RGB của Octopus Pro (chân PB0, 5 V). Không cắm vào EBB36 được vì EBB36 nằm trên tool và tách khỏi xe khi đổi tool. Trong Klipper:

```ini
[neopixel logo]
pin: PB0
chain_count: 3
color_order: GRB
initial_GREEN: 0.6
```
- **Mỗi tool**: 1 cáp 4 lõi (24 V, GND, CAN-H, CAN-L) và 1 ống PTFE dẫn nhựa, bó chung bằng dây rút.

### Thanh đỡ dây

- 5 kẹp in (`umbilical_clip`, xanh lá) bắt vào **mặt sau** dầm sau trên bằng 1 vít M6 + con trượt. Kẹp nằm sau khung nên không chiếm chỗ trên mặt trên.
- Mỗi kẹp có ống cắm nghiêng ra trước 15° và 1 vít M3 tự ren khóa que. Que sợi thủy tinh Ø4 × 500 cắm vào, đầu que ở khoảng z 1060, ngay trên hàng dock (y ≈ 425).
- 4 kẹp đặt thẳng hàng với 4 dock (X 140, 200, 260, 320). Kẹp thứ 5 ở giữa (X 230, giữa T1 và T2) đỡ cáp 12 lõi của xe X.
- Bó dây và ống PTFE của mỗi tool buộc vào đầu que bằng 2 dây rút, rồi thả xuống EBB36 trên tool. Độ dài từ đầu que xuống tool khoảng 0,7–0,8 m để tool chạy được tới góc trước xa nhất. Khi tool về dock, que thẳng lại và kéo bó dây lên.
- Tai nhỏ ở chân ống cắm dùng để buộc dây rút giữ bó dây sát que.

### Giá cuộn nhựa

![Giá cuộn nhựa và thanh đỡ dây](images/assembly-back-iso.png)

- Treo ở **mặt ngoài bên phải** khung. Mỗi cuộn có 1 gá in riêng (`spool_holder`) bắt vào rãnh dầm cạnh bằng 2 vít M6. Trục cuộn nằm ngang theo X, mặt cuộn song song mặt bên máy, nên giá chỉ nhô ra khoảng 100 mm (cuộn chiếm x 478–543).
- **Xếp so le**: tâm cuộn theo Y ở 117,5, 222,5, 327,5, 432,5. Cuộn 0 và 2 gắn trên dầm cạnh giữa, trục ở z 415. Cuộn 1 và 3 gắn trên dầm cạnh trên, trục cao hơn dầm 45 mm (z 595). Hai cuộn kề nhau lệch nhau 180 mm theo chiều cao nên không chạm nhau.
- Trục là **bulông M8 × 100**: đầu lục giác chìm trong hốc ở mặt sau gá, thân xuyên qua bạc của gá. Mỗi cuộn ngồi trên 2 hub in (`spool_hub`, côn vừa lỗ 48–57 mm) có vòng bi 608, nên quay nhẹ. Vòng chặn `spool_collar` (vít M3) ở đầu ngoài giữ cuộn. Thay cuộn: nới vít M3, rút vòng chặn và hub ngoài.
- Mỗi gá có **cột dẫn PTFE** liền khối, cao hơn trục 150 mm. Sợi nhựa từ cuộn đi lên, qua phễu nhỏ vào đầu ống PTFE cắm trên đỉnh cột. Ống của cuộn tầng dưới đi lên trong khe giữa mặt khung và cuộn tầng trên.
- Đường nhựa: cuộn → cột dẫn → ống PTFE đi lên → vắt qua nóc tới đầu que đỡ dây → xuống tool. Mỗi tool cần khoảng 1,6–1,8 m ống PTFE. Orbiter kéo được quãng này. Ống PTFE thường là đủ, chỉ cần đi ống cong đều, không để gấp gãy.
- Cuộn k cấp cho tool Tk. Nên dán nhãn số lên cột dẫn và đầu que.
- Cuộn nằm ngoài khung, không có hộp sấy. Với nhựa hút ẩm (PETG để lâu, TPU, nylon) thì đặt cuộn đó trong hộp sấy riêng và nối ống PTFE từ hộp sang.

## 7. Firmware (Klipper)

Gốc toạ độ là góc trước-trái vùng in (toạ độ khung X 112,5, Y 150). Z = 0 khi béc chạm mặt bàn.

| Trục | position_min | position_max | Home | Ghi chú |
|---|---|---|---|---|
| X | −8,5 | 244,3 | Công tắc, phía max (≈ 244,3) | Dock T0–T3 ở X = 27,5, 87,5, 147,5, 207,5 |
| Y | −2 | 320 | Công tắc, phía min (≈ −2) | Y = 320 là vị trí trong dock |
| Z | 0 | 235 | Cảm biến LJ12 ở giữa bàn | Cơ khí còn dư 5 mm |

Vị trí công tắc tính theo CAD (can gạt ép 1,5 mm thì tác động). Lắp xong phải đo lại `position_endstop`: home, rồi đưa béc về một điểm đã biết (góc vùng in) và chỉnh.

- Lúc in bình thường, macro chặn Y ≤ 235. Đường an toàn đổi tool ở Y ≈ 237. Vùng Y 237–320 chỉ dùng khi đổi tool và phải đi chậm (≤ 50 mm/s).
- Mỗi tool có offset X, Y, Z riêng (`SET_GCODE_OFFSET`). Chỉnh XY bằng mẫu in đo lệch, hoặc sau này thêm camera soi béc. Chỉnh Z bằng cách cho từng tool chạm giấy ở cùng một điểm, so với T0.
- `[servo lock]`: `minimum_pulse_width: 0.0005`, `maximum_pulse_width: 0.0025`, 2 góc 0° và 90°. Sau khi lắp, chỉnh lại để chốt đứng thẳng và nằm ngang đúng.
- Tool đang chờ để ở 150–170 °C. Tool sắp dùng thì làm nóng trước (`SET_HEATER_TEMPERATURE`) để lúc đổi không phải chờ lâu.

### Thứ tự home

Home **Y trước, X sau**. Nếu máy mất điện giữa lúc đổi tool, xe X có thể đang nằm trong hàng dock. Home X trước sẽ kéo xe quét ngang qua các tool đang đỗ. Home Y trước thì xe lùi ra phía trước, xa hàng dock, rồi mới chạy ngang.

1. Hạ bàn 10 mm (coi Z hiện tại là 0, đi Z+10).
2. Home Y về phía trước. Công tắc Y tác động khi mặt trước khớp XY trái ép cần gạt, lúc tâm khối vòng bi Y ở khoảng 78 mm (toạ độ khung).
3. Home X về bên phải. Công tắc X tác động khi cần gạt chạm tấm đầu khớp XY phải, lúc tâm xe X ở khoảng 356,8 mm.
4. Đưa cảm biến vào giữa bàn, home Z.

Nếu cần gạt bị ép quá, hai bên vẫn còn chặn cơ khí: Y dừng ở tâm khối vòng bi Y = 76 (thân công tắc phẳng với mặt sau khối idler trước), X dừng ở xe X = 358,8.

### Cân bàn tự động

Cảm biến LJ12A3-4 nằm ở xe X, lệch so với béc **x −40, y −49**. Bàn có 3 điểm đỡ, mỗi điểm 1 động cơ Z riêng, nên Klipper tự nâng hạ từng góc cho bàn song song với mặt phẳng XY. Không cần vít cân tay.

Lệnh `CALIBRATE_BED` (macro bên dưới) làm 4 bước:

1. **Trả tool đang gắn về dock.** Khi không mang tool, xe X đi được sâu hơn về phía sau (tới béc Y ≈ 275) mà vẫn cách hàng tool đỗ khoảng 36 mm. Nhờ vậy cảm biến đo được tới cách mép sau bàn khoảng 10 mm, phần mà khi mang tool không với tới được.
2. Home XYZ.
3. `Z_TILT_ADJUST`: đo 3 điểm ngay cạnh 3 cột đỡ bàn, chỉnh từng động cơ Z, lặp đến khi lệch dưới 0,0075 mm.
4. `BED_MESH_CALIBRATE`: đo lưới 5 × 5 trên 190 × 215 mm, lưu vào profile `default`. Cảm biến nằm lệch trái 40 mm so với béc nên không với tới khoảng 30 mm bên phải bàn; Klipper ngoại suy phần này từ lưới. Bàn nhôm đúc ít cong nên chấp nhận được.

Bàn nhôm đúc 8 mm ít cong, nên chỉ cần chạy `CALIBRATE_BED` khi mới lắp, khi tháo bàn, hoặc mỗi tuần. Trước mỗi bản in chỉ cần `Z_TILT_ADJUST` (khoảng 30 giây) và nạp mesh đã lưu.

Cảm biến chỉ đo được độ cao bàn so với chính nó. Chiều cao béc của từng tool so với cảm biến lấy từ 2 bước hiệu chỉnh một lần:

- `PROBE_CALIBRATE` với T0 để có `z_offset` của cảm biến.
- Mỗi tool còn lại chạm giấy ở cùng một điểm, ghi chênh lệch so với T0 vào offset Z của tool.

Chỉnh đầu cảm biến (2 đai ốc M12) sao cho khi cảm biến tác động, béc còn cách mặt bàn khoảng 1 mm. Thiết kế đặt đầu cảm biến cao hơn béc 2 mm. Với tấm PEI thép lò xo, LJ12A3-4 thường tác động khi cách khoảng 2,5–3 mm.

### Cấu hình Klipper (phần home và cân bàn)

Chân cắm để trống (`...`), điền theo sơ đồ Octopus Pro khi đi dây. Toạ độ tính từ gốc vùng in.

```ini
[stepper_x]
endstop_pin: ^...            # cong tac X tren xe X
position_min: -8.5
position_endstop: 244.3      # do lai sau khi lap
position_max: 244.3
homing_speed: 50
second_homing_speed: 5
homing_retract_dist: 5

[stepper_y]
endstop_pin: ^...            # cong tac Y tren tru truoc-trai
position_min: -2
position_endstop: -2         # do lai sau khi lap
position_max: 320
homing_speed: 50
second_homing_speed: 5
homing_retract_dist: 5

[stepper_z]                  # cum trai
endstop_pin: probe:z_virtual_endstop
position_min: -3
position_max: 235
# [stepper_z1] = cum phai, [stepper_z2] = cum sau (cung buoc vit, dong, driver nhu stepper_z)

[probe]
pin: ^...                    # LJ12A3-4, qua mach ha ap / opto
x_offset: -40
y_offset: -49
z_offset: 1.0                # chay PROBE_CALIBRATE voi T0
speed: 5
samples: 2
sample_retract_dist: 3
samples_tolerance: 0.01
samples_tolerance_retries: 3

[homing_override]
set_position_z: 0
axes: xyz
gcode:
  G90
  G1 Z10 F600                       ; ha ban 10 mm
  {% set h = params %}
  {% if 'Y' in h or 'X' in h or ('Z' not in h) %}
    G28 Y                           ; Y truoc: lui khoi hang dock
    G28 X
  {% endif %}
  {% if 'Z' in h or ('X' not in h and 'Y' not in h) %}
    G1 X157.5 Y166.5 F12000         ; cam bien vao giua ban
    G28 Z
    G1 Z10 F600
  {% endif %}

[z_tilt]
z_positions:                        # vi tri 3 vit T8
  -44.5, 12.5
  279.5, 12.5
  82.5, 332
points:                             # toa do BEC; cam bien nam canh 3 cot do ban
  69.5, 124.5
  242.5, 124.5                     # X bi chan boi hanh trinh: cam bien cach cot phai 3 mm
  185.5, 266.5                      # Y > 237: chi chay khi khong mang tool
speed: 200
horizontal_move_z: 8
retries: 5
retry_tolerance: 0.0075

[bed_mesh]
speed: 200
horizontal_move_z: 5
mesh_min: 10, 10                    # toa do CAM BIEN
mesh_max: 200, 225                  # X: gioi han hanh trinh - 40; Y 225 can khong mang tool
probe_count: 5, 5
algorithm: bicubic
fade_start: 1
fade_end: 10

[gcode_macro CALIBRATE_BED]
description: Tra tool, home, chinh nghieng ban va do luoi
gcode:
  {% if printer["gcode_macro _TOOL"].current|int >= 0 %}
    DROP_TOOL                       ; macro tra tool cua bo doi tool
  {% endif %}
  G28
  Z_TILT_ADJUST
  G28 Z
  BED_MESH_CALIBRATE PROFILE=default
  SAVE_CONFIG
```

`DROP_TOOL` và biến `_TOOL` là tên giả định, thay bằng tên trong macro đổi tool thật (ví dụ plugin `klipper-toolchanger` dùng `UNSELECT_TOOL`). Macro in nên có `Z_TILT_ADJUST` và `BED_MESH_PROFILE LOAD=default` trong `PRINT_START`. Nếu chạy khi đang mang tool, chặn điểm thứ 3 của `z_tilt` về Y 235 và `mesh_max` về Y 185.

## 8. Vật tư chính (BOM)

Bảng này chỉ có linh kiện mua. Chi tiết in, ốc vít và phụ kiện nhỏ nằm trong `cubion-cad-va-chi-tiet-in.md`.

| Nhóm | Linh kiện | SL |
|---|---|---|
| Khung | Thanh 3030 theo bảng mục 3; thanh 2020 350 + 260 | ≈ 8,3 m + 0,6 m |
| Ti trượt | Thép mạ crôm (ti 1045 hoặc ti trượt WCS): φ10 × 370 × 2, φ12 × 488 × 2, φ12 × 330 × 3 | 7 |
| Vòng bi trượt | LM10LUU × 2, LM12LUU × 5 | 7 |
| Động cơ XY | NEMA17 48 mm (17HS4401S hoặc 17HS8401) | 2 |
| Động cơ Z | NEMA17 liền vít T8 × 300 (bước 8 hoặc 2), đai ốc T8 đồng | 3 |
| Curoa | GT2 6 mm; puly 20T lỗ 5 × 2; idler 20T lỗ 3 × 8 | ≈ 4,2 m |
| Bàn | Nhôm đúc 245 × 245 × 8 (hoặc cắt từ tấm 6061), tấm nhiệt silicon 220 V 235 × 235 (400–500 W), tấm PEI từ tính 235 × 235 | 1 bộ |
| Tool (× 4) | Orbiter 2.0 clone kèm động cơ LDO36, V6 clone 24 V (heater 40 W, nhiệt trở 100K), quạt 3010 24 V, EBB36 CAN | 4 bộ |
| Khớp và khóa | Bi thép 6 mm × 3; chốt thép 3 × 10 × 48; phôi thép Ø6 × 40 cắt còn 27 mm × 1; chốt 3 × 20 × 1; vòng bi F686ZZ × 2; servo DS3218 + horn nhôm 25T × 1 | |
| Dock | Chốt thép 4 × 25 | 8 |
| Mặt trước xe X | Vỏ xanh, mặt đen, giáp menpō, keo phù hợp PETG, tấm khuếch tán trong và 2 vít M2 × 8 tự ren giữ logo | 1 bộ |
| Giữ vòng bi X | Dây rút 3,6 mm, dài 150 mm | 4 (+ dự phòng) |
| Vít xe X | Quạt 5015 dùng 2 vít M3 × 20, mặt nạ dùng M3 × 8 trái và M3 × 12 phải, moay-ơ dùng 2 vít M3 đầu côn 90° theo horn và 1 vít trí M3 × 8 | 7 |
| Xe X | Quạt 5015 24 V; cảm biến LJ12A3-4-Z/BX; đoạn LED WS2812B 5 V 60 bóng/m (cắt 3 bóng) | 1 + 1 + 1 |
| Ốp trang trí | Nẹp PVC che rãnh 3030 rãnh 8, màu xanh lá | ≈ 10 m |
| Công tắc home | Công tắc hành trình cần gạt KW10 / SS-5GL (cần thẳng, không bánh xe) | 2 |
| Điện tử | Octopus Pro, Pi 4, LRS-350-24, SSR-25DA, mạch hạ áp 24 → 6 V, ổ AC-01, quạt 6015, tấm mica 3 mm | |
| Dây | Cáp 4 lõi CAN cho tool (≈ 1,8 m × 4), cáp 12 lõi mềm cho xe X (≈ 1,8 m), ống PTFE 2 × 4 (≈ 7 m) | |
| Đỡ dây | Que sợi thủy tinh Ø4 × 500 (que diều), dây rút | 5 |
| Giá cuộn | Bulông M8 × 100 (ren lửng) làm trục × 4, vòng bi 608ZZ × 8 | |

**Chi phí**: so với bản 8 tool, bớt được 4 bộ tool (Orbiter, động cơ, V6, EBB36), 4 cuộn và gá, khoảng 2 m nhôm 3030, ray ngắn hơn và khoảng 0,7 kg PETG. Bàn, tấm nhiệt và tấm PEI 235 là hàng phổ thông (cỡ Ender 3) nên rẻ hơn cỡ 300. Phần lớn tiền linh kiện vẫn nằm ở các bộ tool. Có thể **mua trước 2 tool**, chạy ổn rồi mới mua thêm. Dock để trống không ảnh hưởng gì.

## 9. Rủi ro và giới hạn

- **Dốc khóa bằng PETG**: mỗi lần đổi tool, chốt thép trượt trên dốc nhựa nên dốc sẽ mòn dần, trong khi lực giữ đến từ 0,3 mm dư ép. Nếu sau vài nghìn lần đổi mà tool bị lỏng, dán một miếng thép mỏng 0,3–0,5 mm lên dốc.
- **Ti trượt kém cứng hơn ray**: vòng bi LM có khe hở và ồn hơn ray MGN, phải tra mỡ. Hai ti X cách nhau 29 mm nên xe chống lắc quanh trục X kém hơn block MGN12H. Nếu thấy bóng mặt hoặc vết rung khi đổi chiều Y, giảm gia tốc Y hoặc thay 2 LM10LUU bằng 4 LM10UU (giữ nguyên nôi).
- **Xe X nặng**: xe, servo, quạt và tool nặng khoảng 0,6 kg, cộng 2 ti X thép khoảng 0,45 kg chạy theo trục Y. Tốc độ in thực tế nên để 100–150 mm/s, gia tốc 2000–3000 mm/s². Tốc độ là ưu tiên cuối nên chấp nhận được.
- **Chưa có cảm biến báo tool đã gắn**: nếu khóa trượt, máy không biết. Có thể thêm sau: một công tắc nhỏ trên xe X, hoặc dùng cảm biến LJ12 dò một miếng thép trên tool.
- **Lỗ bắt Orbiter và EBB36 lấy theo STEP chính hãng**, V6, servo và quạt theo mô hình cộng đồng. Hàng clone có thể lệch; kiểm lại trước khi in 4 tấm tool (mục 7 và 8 trong file CAD).
- **Ốp tool và ống gió gần khối nhiệt**: đáy ốp cách khối nhiệt khoảng 2 mm, 2 nhánh ống gió cách 5 mm. Bắt buộc dùng vỏ silicon cho khối nhiệt và để quạt 3010 tự bật khi hotend trên 50 °C.

## 10. Mô phỏng chuyển động trong preview

Tab **Lắp ráp** của preview web có phần **Mô phỏng in**. Máy chạy theo đúng trình tự và tốc độ của máy thật, có 4 chương trình:

| Chương trình | Nội dung | Thời gian trên máy thật |
|---|---|---|
| Bản in 4 màu | Trả tool, home Y → X → Z, `Z_TILT_ADJUST` 2 lượt, nạp mesh, lấy T0, đường mồi, rồi in khối 50 × 50 × 8 mm chia 4 phần màu (40 lớp, có tháp mồi). Lớp chẵn in T0 → T3, lớp lẻ T3 → T0 nên mỗi lớp 3 lần đổi đầu. Cuối cùng trả tool, đưa xe X ra trước | ≈ 42 phút |
| In 1 màu | T0 in khối 40 × 40 × 10 mm (50 lớp): vách trong, vách ngoài, 2 lớp đặc đầu/cuối ±45°, infill thưa 18 % | ≈ 11 phút |
| Chạy không | Home, cân bàn, lấy T0, chạy 2 vòng quanh vùng in và 24 lần nhảy giữa các điểm (rút nhựa, nhấc Z 0,4 mm) | ≈ 1,5 phút |
| Đổi đầu liên tục | T0 → T1 → T2 → T3 → T0 từ giữa bàn | ≈ 40 giây, mỗi lần đổi 8–9 giây |

- Tốc độ dùng trong mô phỏng: in vách ngoài 60, vách trong 100, infill 150, lớp đầu 30 mm/s; chạy không 250 mm/s; gia tốc 3000 mm/s². Khi đổi đầu: đi ngang 300 mm/s, ra vào dock 60 mm/s với gia tốc 1000. Trục Z (bàn) tối đa 15 mm/s. Mỗi lệnh đi theo biên dạng tốc độ hình thang, nên thời gian gần với máy thật. Klipper còn nối góc mượt nên máy thật nhanh hơn một chút ở các đoạn ngắn.
- Nhựa đùn ra được vẽ thành sợi rộng 0,45 mm, dày đúng chiều cao lớp, theo màu cuộn của từng tool (T0 trắng, T1 đỏ, T2 xanh lá, T3 xanh dương). Vật in gắn vào bàn nên đi lên xuống theo bàn. Đường chạy không của lớp đang in vẽ bằng nét xanh mảnh.
- Bảng bên trái hiện việc đang làm (in, chạy không, đổi đầu, home/cân bàn), lớp, đầu in đang gắn, tốc độ tức thời, thời gian trên máy thật và 10 dòng G-code gần nhất. Tốc độ mô phỏng chỉnh được từ ×1 (bằng máy thật) đến ×100. Nút **Nhìn cận bàn in** đưa camera vào trước bàn.
- Toạ độ G-code là toạ độ firmware (gốc ở góc trước-trái vùng in), khớp với cấu hình Klipper ở mục 7.

