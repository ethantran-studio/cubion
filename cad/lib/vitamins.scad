// Linh kien mua san (mo hinh don gian de kiem tra lap rap).
// Khi STOCK = true (config.scad), cum dau in dung mo hinh that trong stock.scad.
include <stock.scad>

C_ALU   = [0.75, 0.77, 0.80];
C_STEEL = [0.55, 0.57, 0.60];
C_BLACK = [0.15, 0.15, 0.17];
C_BELT  = [0.10, 0.10, 0.10];
C_BRASS = [0.80, 0.65, 0.25];
C_PCB   = [0.12, 0.35, 0.18];
C_FRAME = [0.13, 0.13, 0.14];   // nhom den kieu Rat Rig

// Profile nhom s x s (2020: ranh 6, 3030: ranh 8), dung theo +z tu z = 0, tam o (0, 0)
module ext_prof(s, len) {
    h = s / 2; sw = s >= 30 ? 8 : 6; lip = s >= 30 ? 2.2 : 1.8; cav = s >= 30 ? 6.8 : 4.5;
    color(C_FRAME) difference() {
        translate([-h, -h, 0]) cube([s, s, len]);
        for (a = [0, 90, 180, 270]) rotate([0, 0, a]) {
            translate([h - lip, -sw / 2, -1]) cube([lip + 0.1, sw, len + 2]);
            translate([h - lip - cav, -sw, -1]) cube([cav, sw * 2, len + 2]);
        }
        translate([0, 0, -1]) cylinder(d = s >= 30 ? 6.8 : 4.2, h = len + 2, $fn = 20);
    }
}
// Dat profile: p = goc min, axis = "x" | "y" | "z"
module ext_at(p, axis, len, s = E) {
    h = s / 2;
    if (axis == "z") translate([p[0] + h, p[1] + h, p[2]]) ext_prof(s, len);
    if (axis == "x") translate([p[0], p[1] + h, p[2] + h]) rotate([0, 90, 0]) ext_prof(s, len);
    if (axis == "y") translate([p[0] + h, p[1], p[2] + h]) rotate([-90, 0, 0]) ext_prof(s, len);
}

// Ray MGN12 doc theo +X, day o z = 0, tam o y = 0
module mgn_rail(len) {
    color(C_STEEL) difference() {
        translate([0, -RAIL_W / 2, 0]) cube([len, RAIL_W, RAIL_H]);
        off = (len - floor(len / RAIL_PITCH) * RAIL_PITCH) / 2 + RAIL_PITCH / 2;
        for (x = [off : RAIL_PITCH : len - 1]) translate([x, 0, -1]) {
            cylinder(d = 3.5, h = 12, $fn = 16);
            translate([0, 0, RAIL_H - 3]) cylinder(d = 6, h = 4, $fn = 16);
        }
    }
}
// Block MGN12H, tam o (0, 0), cung he voi ray
module mgn_block() {
    color([0.35, 0.37, 0.40]) difference() {
        translate([-BLK_L / 2, -BLK_W / 2, BLK_GAP]) cube([BLK_L, BLK_W, BLK_H - BLK_GAP]);
        translate([-BLK_L / 2 - 1, -RAIL_W / 2 - 0.5, -1]) cube([BLK_L + 2, RAIL_W + 1, RAIL_H + 1.5]);
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * BLK_HC / 2, sy * BLK_HB / 2, BLK_H - 5]) cylinder(d = 2.5, h = 6, $fn = 12);
    }
}

// NEMA17: mat lap o z = 0, than di xuong, truc di len
module nema17(body = 40, shaft = 24) {
    color(C_BLACK) translate([-21.15, -21.15, -body]) cube([42.3, 42.3, body]);
    color(C_ALU) cylinder(d = 22, h = 2);
    color(C_STEEL) cylinder(d = 5, h = shaft, $fn = 16);
}
// Puly GT2 20T, z = tam duong curoa
module gt2_pulley(hub_below = true) {
    color(C_ALU) {
        translate([0, 0, -3.5]) cylinder(d = 12.2, h = 7);
        translate([0, 0, 3.5]) cylinder(d = 16, h = 1);
        translate([0, 0, -4.5]) cylinder(d = 16, h = 1);
        translate([0, 0, hub_below ? -11.5 : 4.5]) cylinder(d = 13, h = 7);
    }
}
// Idler GT2 20T lo 3 mm, z = tam duong curoa (cao 8.5)
module idler() {
    color(C_ALU) {
        translate([0, 0, -3.5]) cylinder(d = 12.2, h = 7);
        for (z = [-4.25, 3.25]) translate([0, 0, z]) cylinder(d = 18, h = 1);
    }
}
// Doan curoa thang giua 2 diem (x, y) o cao z
module belt_seg(a, b, z) {
    color(C_BELT) hull() {
        translate([a[0], a[1], z - 3]) cylinder(d = 1.4, h = 6, $fn = 8);
        translate([b[0], b[1], z - 3]) cylinder(d = 1.4, h = 6, $fn = 8);
    }
}

// Hotend V6 (clone): dinh o z = 0, bec o z = -62.3; khoi nhiet chia ve +y
module e3d_v6() if (STOCK) color(C_ALU) stock_e3d_v6(); else {
    color(C_ALU) {
        translate([0, 0, -3.7]) cylinder(d = 16, h = 3.7);
        translate([0, 0, -9.7]) cylinder(d = 12, h = 6);
        translate([0, 0, -12.7]) cylinder(d = 16, h = 3);
        for (i = [0 : 10]) translate([0, 0, -15 - i * 2.6]) cylinder(d = 22.3, h = 1);
        translate([0, 0, -42.7]) cylinder(d = 9, h = 30);
    }
    color(C_STEEL) translate([0, 0, -45.5]) cylinder(d = 3, h = 3);
    color(C_ALU) translate([-8, -8.5, -57.5]) cube([16, 20, 11.5]);
    color(C_BRASS) {
        translate([0, 0, -59.8]) cylinder(d = 7, h = 2.5, $fn = 6);
        translate([0, 0, -62.3]) cylinder(d1 = 1, d2 = 5, h = 2.5);
    }
}
// Quat truc 30x30x10 nam trong mat phang YZ: mat sau o x = 0, thoi theo -x
module fan3010_x() if (STOCK) color(C_BLACK) stock_fan3010_x(); else {
    color(C_BLACK) difference() {
        translate([0, -15, -15]) cube([10, 30, 30]);
        translate([-1, 0, 0]) rotate([0, 90, 0]) cylinder(d = 28, h = 12);
    }
}
// Quat sen 5015: than trong mat phang XZ (day theo y tu 0 den 15, mat hut o y = 0), tam truc o (0, 0),
// mieng thoi x 7.5..27.5 huong -Z, mieng o z = -25.4; 2 tai bat o (23, 20) va (-20, -18)
module blower5015() if (STOCK) color(C_BLACK) stock_blower5015(); else {
    color(C_BLACK) {
        translate([-23.8, 0, -25.7]) cube([51.3, 15, 51.4]);
    }
}
// Bo dun Orbiter 2.0 (clone) + dong co LDO 36STH20 + board CAN EBB36 bat sau dong co.
// Goc: duong soi tai (0, 0), z = 0 o day vo Orbiter (= dinh V6). Vo truoc o y = -12.6, dong co huong +y.
// Bat bang 2 vit M3 tu duoi len tai ORB_MOUNT (x, y) so voi duong soi.
ORB_MOUNT = [[-19.44, 0], [17.56, 0]];
module orbiter2() if (STOCK) { color([0.25, 0.27, 0.30]) stock_orbiter2(); color(C_PCB) stock_ebb36(); } else {
    color([0.25, 0.27, 0.30]) translate([-24, -12.6, 0]) cube([46, 21, 47]);
    color(C_BLACK) translate([-6.3, 2.5, 14.7]) rotate([-90, 0, 0]) cylinder(d = 36, h = 20);
    color(C_PCB) translate([-32, 30.5, -9]) cube([51, 2, 38]);
}
// Servo DS3218 (20 kg.cm): truc ra o goc, huong +y; mat tren than o y = 0, than y [-36.5, 0], z +-10, x [-30.6, 9.6];
// tai bat y [-8.8, -6], 4 lo cach 49.5 x 10 tai x -35.2 / 14.3; dia horn tron 20 mm dinh o y = 10.5
module servo_ds3218() if (STOCK) color([0.12, 0.25, 0.55]) stock_servo_ds3218(); else {
    color([0.12, 0.25, 0.55]) {
        translate([-30.6, -36.5, -10]) cube([40.2, 36.5, 20]);
        translate([-37.7, -8.8, -9]) cube([54.6, 3.2, 18]);       // tai bat
    }
    color(C_STEEL) rotate([-90, 0, 0]) cylinder(d = 20, h = 10.5);
}
// Cam bien tu LJ12A3-4-Z/BX: dau do o z = 0, than di len
module lj12_probe() if (STOCK) color([0.85, 0.55, 0.15]) stock_lj12_probe(); else {
    color([0.85, 0.55, 0.15]) cylinder(d = 12, h = 6);
    color(C_STEEL) translate([0, 0, 6]) cylinder(d = 12, h = 54);
}

// Truc vit T8 lien dong co
module z_motor_leadscrew() {
    nema17(40, 0);
    color(C_STEEL) cylinder(d = 8, h = LS_L);
}
// Dai oc dong T8 co bich, z = 0 o mat bich
module t8_nut() {
    color(C_BRASS) {
        cylinder(d = 22, h = 3.5);
        translate([0, 0, -11.5]) cylinder(d = 10.2, h = 11.5);
    }
}

// ---------- Dien tu (mat ben trai, tam dung trong mat phang YZ, linh kien chia ve -x) ----------
// Nguon Mean Well LRS-350-24: 215 (y) x 115 (z) x 30 (x), cuc day o dau +y
module psu_lrs350() {
    color([0.78, 0.79, 0.80]) translate([-30, 0, 0]) cube([30, 215, 115]);
    color([0.1, 0.1, 0.1]) translate([-30.1, 215 - 14, 10]) cube([12, 14, 95]);
}
// BTT Octopus Pro: 160 (y) x 100 (z)
module octopus_pro() {
    color(C_PCB) translate([-1.6, 0, 0]) cube([1.6, 160, 100]);
    color([0.15, 0.15, 0.15]) {
        for (i = [0 : 7]) translate([-6.6, 15 + i * 17, 40]) cube([5, 10, 10]);
        translate([-10.6, 3, 3]) cube([9, 154, 8]);
    }
}
// Raspberry Pi 4: 85 (y) x 56 (z)
module rpi4() {
    color(C_PCB) translate([-1.6, 0, 0]) cube([1.6, 85, 56]);
    color(C_ALU) translate([-17.6, 85 - 22, 2]) cube([16, 22, 52]);
}
// SSR-25DA cho tam nhiet ban 220 V: 62 (y) x 45 (z) x 23 (x)
module ssr25() color([0.1, 0.1, 0.1]) translate([-23, 0, 0]) cube([23, 62, 45]);
// O cam AC-01: mat bich tai x = 0, than lui vao +x
module iec_inlet() {
    color([0.1, 0.1, 0.1]) {
        translate([-3, -25, -15.5]) cube([3, 50, 31]);
        translate([0, -23.5, -13.5]) cube([24, 47, 27]);
    }
}
// Quat 6015 giai nhiet board: mat sau o x = 0, thoi ra -x
module fan6015() {
    color(C_BLACK) difference() {
        translate([-15, -30, -30]) cube([15, 60, 60]);
        translate([-16, 0, 0]) rotate([0, 90, 0]) cylinder(d = 56, h = 17);
    }
}

// Cong tac hanh trinh co can gat (loai KW10 / SS-5GL, 20 x 6.4 x 10.2). Goc local: tam day than,
// x = chieu dai (-10..10), y = be day (-3.2..3.2), z = chieu cao (day 0, mat tren 10.2, can gat nam tren mat tren).
// Can tu do cao hon mat tren 3.5 mm o dau can (x = +11), tac dong khi bi ep vao ~1.5 mm.
SW_L = 20; SW_W = 6.4; SW_H = 10.2;
SW_HOLES = [[-4.75, 2.9], [4.75, 2.9]];   // lo M2 xuyen theo y: (x, z) - kiem tra theo hang thuc te
SW_LEVER = 3.5;                            // do cao dau can khi tu do
SW_TRIG  = 2.0;                            // dau can cach mat tren luc tac dong
module microswitch() {
    color([0.15, 0.15, 0.17]) difference() {
        translate([-SW_L / 2, -SW_W / 2, 0]) cube([SW_L, SW_W, SW_H]);
        for (h = SW_HOLES) translate([h[0], 0, h[1]]) rotate([90, 0, 0]) cylinder(d = 2.3, h = SW_W + 2, center = true, $fn = 16);
    }
    color([0.85, 0.15, 0.1]) translate([1, 0, SW_H]) cylinder(d = 2.5, h = 1, $fn = 16);               // nut nhan
    color(C_STEEL) hull() {                                                                            // can gat
        translate([-8, -2, SW_H + 0.3]) cube([1, 4, 0.4]);
        translate([10.5, -2, SW_H + SW_LEVER - 0.4]) cube([1, 4, 0.4]);
    }
    color(C_BRASS) for (x = [-7, 0, 7]) translate([x - 0.4, -1.5, -4]) cube([0.8, 3, 4]);         // chan han
}

// Cuon nhua 1 kg chuan: OD 200, rong 65, lo 53. Truc theo y, tam o goc.
SPOOL_D = 200; SPOOL_W = 65; SPOOL_BORE = 53;
module spool_1kg(c = [0.85, 0.85, 0.85]) rotate([-90, 0, 0]) {
    color([0.2, 0.2, 0.22]) for (z = [-SPOOL_W / 2, SPOOL_W / 2 - 2.5]) translate([0, 0, z])
        difference() { cylinder(d = SPOOL_D, h = 2.5, $fn = 64); translate([0, 0, -1]) cylinder(d = SPOOL_BORE, h = 5); }
    color(c) translate([0, 0, -SPOOL_W / 2 + 2.5]) difference() {
        cylinder(d = SPOOL_D - 16, h = SPOOL_W - 5, $fn = 64);
        translate([0, 0, -1]) cylinder(d = SPOOL_BORE, h = SPOOL_W);
    }
}
// Vong bi 608 (8 x 22 x 7), truc theo y, mat sau o y = 0
module bearing_608() color(C_STEEL) rotate([-90, 0, 0]) difference() { cylinder(d = 22, h = 7); translate([0, 0, -1]) cylinder(d = 8, h = 9); }
// Thanh thep tron theo y
module smooth_rod_y(d, len) color(C_STEEL) rotate([-90, 0, 0]) cylinder(d = d, h = len);
// Que soi thuy tinh do day (mau vang nhat), theo +z
module fiber_rod(d, len) color([0.92, 0.85, 0.55]) cylinder(d = d, h = len, $fn = 16);
