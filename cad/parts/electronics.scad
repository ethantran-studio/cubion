// Dien tu gan mat ngoai phia sau: tam mica 3 mm cach khung 6 mm.
// Tang duoi: nguon LRS-350-24 + SSR cho tam nhiet ban 220 V. Tang tren: Octopus Pro + Raspberry Pi 4 trong hop che co quat 6015.
// Cac module viet trong toa do cuc bo cua tam (xem config): linh kien chia ve -x. Dung elec_tf() de dat len may. In PETG.
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "psu_cap";

// toa do tam -> the gioi: tam nam sau dam sau, mat linh kien quay ra sau
module elec_tf() translate([0, FY[1], 0]) rotate([0, 0, -90]) children();

PSU_P  = [25, 55];      // goc (y, z) nguon
PSU_S  = [215, 115, 30];
SSR_P  = [315, 55];
OCT_P  = [140, 225];
PI_P   = [167, 350];
STANDOFF = 6;
PC_Y  = [PSU_P[0] + PSU_S[0] - 30, PSU_P[0] + PSU_S[0] + 60];   // nap cuc day nguon + o cam
PC_Z  = [PSU_P[1] - 10, PSU_P[1] + PSU_S[1] + 10];
PC_D  = 45;
INLET  = [47.5, 27.5];                                           // lo o AC-01 (y x z)
INLET_C = [PC_Y[1] - 28, (PC_Z[0] + PC_Z[1]) / 2];
CLIP_Y = [PSU_P[0] - 10, PSU_P[0] + 22];
BC_Y   = [OCT_P[0] - 18, OCT_P[0] + 160 + 18];                   // hop che board
BC_Z   = [OCT_P[1] - 22, PI_P[1] + 56 + 16];
BC_D   = 40;
FAN_C  = [(BC_Y[0] + BC_Y[1]) / 2, OCT_P[1] + 50];

// Hop che mo ve phia tam: khoang y, z, sau d (theo -x), vach EW, 4 tai bat M3
module cover_box(y, z, d, top_ears = false) {
    ears = top_ears ? [[y[0] + 12, z[0] - 5], [y[1] - 12, z[0] - 5], [y[0] + 12, z[1] + 5], [y[1] - 12, z[1] + 5]]
                    : [[y[0] - 5, z[0] + 10], [y[1] + 5, z[0] + 10], [y[0] - 5, z[1] - 10], [y[1] + 5, z[1] - 10]];
    difference() {
        union() {
            span([PX - d, PX], y, z);
            for (e = ears) {
                span([PX - 5, PX], [e[0] - 6, e[0] + 6], [e[1] - 6, e[1] + 6]);
                // Gan doc hai ben tai, de trong duong vao dau vit
                if (!top_ears) for (s=[-1,1]) let(ye=e[0]<y[0]?y[0]:y[1], ze=e[1]+s*5)
                    hull() {
                        span([PX-16,PX-5+EPS],[ye-0.6,ye+0.6],[ze-0.9,ze+0.9]);
                        span([PX-5,PX-4],[e[0]-5,e[0]+5],[ze-0.9,ze+0.9]);
                    }
            }
        }
        span([PX - d + EW, PX + 1], [y[0] + EW, y[1] - EW], [z[0] + EW, z[1] - EW]);
        for (e = ears) xhole(e, M3, PX - 6, PX + 1);
        children();
    }
}

module psu_cap() chamfer_env([PX - PC_D, PX], PC_Y, [PC_Z[0] - 11, PC_Z[1] + 11], 2) cover_box(PC_Y, PC_Z, PC_D, true) {
    span([PX - PC_D - 1, PX + 1], [PC_Y[0] - 1, PC_Y[0] + EW + 1], [PSU_P[1], PSU_P[1] + PSU_S[1]]);   // nguon luon vao
    span([PX - PC_D - 1, PX - PC_D + EW + 1], [INLET_C[0] - INLET[0] / 2, INLET_C[0] + INLET[0] / 2],
         [INLET_C[1] - INLET[1] / 2, INLET_C[1] + INLET[1] / 2]);                                         // o cam
    span([PX - 30, PX - 8], [PC_Y[0] + 10, PC_Y[0] + 30], [PC_Z[1] - EW - 1, PC_Z[1] + 1]);           // khe day DC len
}
module psu_clip() chamfer_env([PX - PSU_S[2] - EW, PX], [CLIP_Y[0] - 11, CLIP_Y[1]], PC_Z, 2) difference() {
    cover_box(CLIP_Y, PC_Z, PSU_S[2] + EW);
    span([PX - PSU_S[2] - EW - 1, PX + 1], [CLIP_Y[0] + EW, CLIP_Y[1] + 1], [PSU_P[1], PSU_P[1] + PSU_S[1]]);
}
module board_cover() chamfer_env([PX - BC_D, PX], [BC_Y[0] - 11, BC_Y[1] + 11], BC_Z, 3) cover_box(BC_Y, BC_Z, BC_D) {
    xhole(FAN_C, 56, PX - BC_D - 1, PX - BC_D + EW + 1);
    for (sy = [-1, 1], sz = [-1, 1]) xhole(FAN_C + [sy, sz] * 25, 3.4, PX - BC_D - 1, PX - BC_D + EW + 1);
    for (i = [0 : 5]) span([PX - BC_D - 1, PX - BC_D + EW + 1], [BC_Y[0] + 15 + i * 8, BC_Y[0] + 19 + i * 8], [BC_Z[1] - 60, BC_Z[1] - 15]);
    // Chia khe day thanh 6 cua bo tron, gan 5 mm de buoc day va rut ngan nhip bac cau
    pitch = (BC_Y[1]-BC_Y[0]-40)/6;
    for (i = [0:5]) hull() for (dx=[-29,-9], sy=[-1,1])
        zhole([PX+dx,BC_Y[0]+20+(i+0.5)*pitch+sy*(pitch/2-5.5)],6,BC_Z[1]-EW-1,BC_Z[1]+1);
}

module panel_spacer() difference() { cylinder(d = 14, h = PNL_GAP); translate([0, 0, -1]) cylinder(d = MF, h = PNL_GAP + 2); }

// Tam mica 3 mm (khoan theo mau khi lap)
module electronics_panel() color([0.08, 0.08, 0.09]) difference() {
    span(PNL_X, PNL_Y, PNL_Z);
    for (b = PNL_BOLTS) xhole(b, MF, PNL_X[0] - 1, PNL_X[1] + 1);
}

module elec_vitamins() {
    translate([PX, PSU_P[0], PSU_P[1]]) psu_lrs350();
    translate([PX, SSR_P[0], SSR_P[1]]) ssr25();
    translate([PX - STANDOFF, OCT_P[0], OCT_P[1]]) octopus_pro();
    translate([PX - STANDOFF, PI_P[0], PI_P[1]]) rpi4();
    translate([PX - PC_D, INLET_C[0], INLET_C[1]]) iec_inlet();
    translate([PX - BC_D, FAN_C[0], FAN_C[1]]) mirror([1, 0, 0]) translate([15, 0, 0]) fan6015();
    for (p = [[OCT_P[0] + 4, OCT_P[1] + 4], [OCT_P[0] + 156, OCT_P[1] + 4], [OCT_P[0] + 4, OCT_P[1] + 96], [OCT_P[0] + 156, OCT_P[1] + 96],
              [PI_P[0] + 3.5, PI_P[1] + 3.5], [PI_P[0] + 61.5, PI_P[1] + 3.5], [PI_P[0] + 3.5, PI_P[1] + 52.5], [PI_P[0] + 61.5, PI_P[1] + 52.5]])
        color(C_BRASS) translate([PX - STANDOFF, p[0], p[1]]) rotate([0, 90, 0]) cylinder(d = 5, h = STANDOFF, $fn = 6);
}

// In: mat ngoai (phia -x) up xuong ban, mieng hop huong len
module elec_print(part = PART) {
    if (part == "psu_cap")      translate([0, 0, -(PX - PC_D)]) rotate([0, -90, 0]) psu_cap();
    if (part == "psu_clip")     translate([0, 0, -(PX - PSU_S[2] - EW)]) rotate([0, -90, 0]) psu_clip();
    if (part == "board_cover")  translate([0, 0, -(PX - BC_D)]) rotate([0, -90, 0]) board_cover();
    if (part == "panel_spacer") panel_spacer();
}

elec_print();
