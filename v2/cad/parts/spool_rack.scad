// Gia cuon nhua 4 cuon o mat ngoai ben phai khung: moi cuon 1 ga (spool_holder) bat vao dam canh,
// truc cuon nam ngang theo x (mat cuon song song mat ben may) nen chi nho ra ~105 mm.
// 2 cuon duoi tren dam canh giua (z 475), 2 cuon tren tren dam canh tren (truc cao hon dam 45 mm),
// xep so le theo y. Ong PTFE moi cuon di len trong khe giua mat khung va cuon tang tren.
// In PETG. Toa do the gioi.
//  - spool_holder : tam ap dam (2 vit M6) + bac truc (bulong M8 x 100 lam truc) + cot dan ong PTFE
//  - spool_hub    : hub chen vao lo cuon, ep vong bi 608
//  - spool_collar : vong chan ngoai cung tren truc (vit M3)
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "spool_holder_low";

SR_X0  = FX[1];                         // mat ngoai khung ben phai
SR_PITCH = 105;
function sr_y(k) = FY[1] / 2 + (k - (N_TOOL - 1) / 2) * SR_PITCH;   // 117.5, 222.5, 327.5, 432.5
function sr_up(k) = k % 2 == 1;                                       // le: tang tren
SR_BEAM_Z = [(MID_Z[0] + MID_Z[1]) / 2, TOP - E / 2];               // tam dam canh giua / dam canh tren
SR_DZ  = [0, 45];                                                     // truc cao hon tam dam
function sr_z(k) = SR_BEAM_Z[sr_up(k) ? 1 : 0] + SR_DZ[sr_up(k) ? 1 : 0];
// Theo x (tu mat khung ra): tam ap 0..6 | bac 6..14 | vai 14..15 | hub 15..18 | cuon 18..83 | hub 83..86 | collar 86..96
SH_PL  = 6;
SH_BOSS = [SH_PL, 14];
SPOOL_X = [18, 18 + SPOOL_W];
HUB = [66, 3, 57, 48, 12];             // flange OD, day flange, con OD lon, con OD nho, dai con
COL = [20, 9, 11, 1];                  // collar OD, rong, vai OD, vai cao
SH_IN  = [11, -24];                    // lo ong PTFE (x, y local), cao hon truc 150 mm
SH_IN_H = 150;

// ---------- Ga cuon: goc local o mat khung, tam dam (y = tam cuon), truc o z = dz ----------
module spool_holder(dz) difference() {
    union() {
        span([0, SH_PL], [-30, 30], [-15, max(15, dz + 15)]);                              // tam ap dam
        translate([SH_BOSS[0] - EPS, 0, dz]) rotate([0, 90, 0]) cylinder(d = 30, h = SH_BOSS[1] - SH_BOSS[0] + EPS);
        translate([SH_BOSS[1] - EPS, 0, dz]) rotate([0, 90, 0]) cylinder(d = COL[2], h = 1 + EPS);   // vai cham vong trong 608
        span([SH_PL - EPS, 16], [-30, -12], [-15, dz + SH_IN_H + 12]);                    // cot dan PTFE
    }
    // Nhuong dau vit M6 va duong dua luc giac qua cot dan
    xhole([-22,0], MF_HEAD+1.5, SH_PL, 17);
    for (y = [-22, 22]) xhole([y, 0], MF, -1, SH_PL + 1);                                // 2 vit M6 vao ranh dam
    translate([-1, 0, dz]) rotate([0, 90, 0]) cylinder(d = 8.4, h = 30);                  // bulong M8 lam truc
    translate([-0.01, 0, dz]) rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(d = 13.4/cos(30), h = 5.5, $fn = 6);   // hoc dau M8
    translate([SH_IN[0], SH_IN[1], dz + SH_IN_H]) cylinder(d = 4.2, h = 20);             // ong PTFE cam tu tren
    // Cua dua soi tu phia cuon, thoang de luon soi truc tiep vao ong PTFE
    span([SH_IN[0]-4,17], [SH_IN[1]-4,SH_IN[1]+5], [dz+SH_IN_H-32,dz+SH_IN_H-17]);
    translate([SH_IN[0],SH_IN[1],dz+SH_IN_H-17-EPS]) cylinder(d1=7,d2=3.6,h=3);
    translate([SH_IN[0], SH_IN[1], dz + SH_IN_H - 15]) cylinder(d = 3.6, h = 15+EPS);         // ranh soi nhua vao phieu
    // khoet nhe cot
    for (z = [dz + 30 : 30 : dz + SH_IN_H - 50]) translate([SH_PL + 2, -31, z]) cube([6, 20, 14]);
}

module spool_bolt_check() for (dz=SR_DZ) intersection() {
    spool_holder(dz);
    union() for (y=[-22,22]) {
        xhole([y,0],6,-1,SH_PL+1);
        xhole([y,0],MF_HEAD,SH_PL,18);
    }
}

// ---------- Hub cuon (truc theo y, mat flange o y = 0, con huong +y) ----------
module spool_hub() rotate([-90, 0, 0]) difference() {
    union() {
        cylinder(d = HUB[0], h = HUB[1], $fn = 64);
        translate([0, 0, HUB[1] - EPS]) cylinder(d1 = HUB[2], d2 = HUB[3], h = HUB[4], $fn = 64);
    }
    cylinder(d1=23.3,d2=22.1,h=0.6);
    translate([0, 0, -1]) cylinder(d = 22.1, h = 7 + 1);              // vong bi 608 ep tu mat flange
    translate([0, 0, -1]) cylinder(d = 12, h = 30);
    difference() {                                                     // vo con day 3 mm
        translate([0, 0, HUB[1]]) cylinder(d1 = HUB[2] - 6, d2 = HUB[3] - 6, h = HUB[4] + 0.1, $fn = 64);
        cylinder(d = 30, h = 40);
    }
    // Lo giam nhua chi xuyen mat bich, khong cat vo con
    for (a = [0 : 60 : 300]) rotate([0, 0, a]) translate([20, 0, -1]) cylinder(d = 8, h = HUB[1]+1+EPS);
}

// ---------- Vong chan (truc theo y, vai o y = 0 huong -y, than huong +y) ----------
module spool_collar() rotate([90, 0, 0]) difference() {
    union() {
        cylinder(d = COL[0], h = COL[1]);
        translate([0, 0, -COL[3]]) cylinder(d = COL[2], h = COL[3] + EPS);
    }
    translate([0, 0, -2]) cylinder(d = 8.3, h = 20);
    translate([0, 0, COL[1] / 2]) rotate([0, 90, 0]) cylinder(d = M3, h = 20);
    translate([6.5, 0, COL[1] / 2]) cube([2.8, M3_NUT, COL[1] + 1], center = true);
}

// ---------- Lap rap ----------
SPOOL_COLORS = [[0.9, 0.9, 0.9], [0.85, 0.2, 0.15], [0.16, 0.7, 0.3], [0.15, 0.35, 0.8]];
module sr_at(k) translate([SR_X0, sr_y(k), sr_z(k)]) children();              // goc o truc cuon, x tren mat khung
module sr_x_axis() rotate([0, 0, -90]) children();                            // truc y local -> +x

module sr_holders() for (k = [0 : N_TOOL - 1])
    translate([SR_X0, sr_y(k), SR_BEAM_Z[sr_up(k) ? 1 : 0]]) spool_holder(SR_DZ[sr_up(k) ? 1 : 0]);
module sr_collars() for (k = [0 : N_TOOL - 1])
    sr_at(k) translate([SPOOL_X[1] + HUB[1] + COL[3], 0, 0]) sr_x_axis() mirror([0, 1, 0]) spool_collar();
module spool_rack_printed() for (k = [0 : N_TOOL - 1]) {
    up = sr_up(k);
    translate([SR_X0, sr_y(k), SR_BEAM_Z[up ? 1 : 0]]) spool_holder(SR_DZ[up ? 1 : 0]);
    sr_at(k) {
        translate([15, 0, 0]) sr_x_axis() spool_hub();                                  // hub trong, con huong +x
        translate([SPOOL_X[1] + HUB[1], 0, 0]) sr_x_axis() mirror([0, 1, 0]) spool_hub(); // hub ngoai, con huong -x
        translate([SPOOL_X[1] + HUB[1] + COL[3], 0, 0]) sr_x_axis() mirror([0, 1, 0]) spool_collar();
    }
}
module sr_spools() for (k = [0 : N_TOOL - 1]) sr_at(k) translate([(SPOOL_X[0] + SPOOL_X[1]) / 2, 0, 0]) sr_x_axis() spool_1kg(SPOOL_COLORS[k]);
module sr_axles() for (k = [0 : N_TOOL - 1]) sr_at(k) color(C_STEEL) {
    rotate([0, 90, 0]) cylinder(d = 8, h = 100);
    rotate([0, 90, 0]) rotate([0,0,30]) cylinder(d = 13/cos(30), h = 5.3, $fn = 6);
}
module sr_bearings() for (k = [0 : N_TOOL - 1]) sr_at(k) {
    translate([15, 0, 0]) sr_x_axis() bearing_608();
    translate([SPOOL_X[1] + HUB[1], 0, 0]) sr_x_axis() mirror([0, 1, 0]) bearing_608();
}
// ong PTFE tu cot dan di thang len cao hon mat tren khung (sau do vat sang que do day)
module sr_ptfe() for (k = [0 : N_TOOL - 1])
    color([0.95, 0.95, 0.95, 0.8]) translate([SR_X0 + SH_IN[0], sr_y(k) + SH_IN[1], sr_z(k) + SH_IN_H + 2])
        cylinder(d = 4, h = max(20, TOP + 140 - (sr_z(k) + SH_IN_H)), $fn = 12);
module spool_rack_vitamins() { sr_axles(); sr_spools(); sr_bearings(); sr_ptfe(); }

// ---------- Huong in ----------
module spool_print(part = PART) {
    // ga: mat y = -30 (canh cot dan) up xuong ban
    if (part == "spool_holder_low")  rotate([90, 0, 0]) translate([0, 30, 0]) spool_holder(SR_DZ[0]);
    if (part == "spool_holder_high") rotate([90, 0, 0]) translate([0, 30, 0]) spool_holder(SR_DZ[1]);
    if (part == "spool_hub")    rotate([90, 0, 0]) spool_hub();                                  // flange xuong ban
    if (part == "spool_collar") translate([0, 0, COL[1]]) rotate([90, 0, 0]) spool_collar();   // vai huong len
}

spool_print();
