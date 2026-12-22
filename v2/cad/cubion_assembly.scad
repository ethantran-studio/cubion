// Cubion XL - lap rap tong the (khung 3030, CoreXY, doi tool tu dong 4 dau). Mo bang OpenSCAD, F5 de xem.
// Doi yb / xc / bed_top / TOOL trong config.scad (hoac -D) de xem cac vi tri hanh trinh.
include <config.scad>
include <lib/util.scad>
include <lib/vitamins.scad>
use <parts/xy_joint.scad>
use <parts/corner_parts.scad>
use <parts/carriage.scad>
use <parts/tool.scad>
use <parts/dock.scad>
use <parts/z_parts.scad>
use <parts/misc_parts.scad>
use <parts/electronics.scad>
use <parts/endstops.scad>
use <parts/umbilical.scad>
use <parts/spool_rack.scad>
use <parts/trim.scad>
use <parts/rod_parts.scad>

C_PETG   = [0.07, 0.07, 0.08];   // PETG den (chi tiet chiu luc)
C_ACCENT = [0.16, 0.70, 0.30];   // PETG xanh la (khoi goc, idler truoc, vo quat, tay dock, hop dien)

SHOW_FRAME   = true;
SHOW_XY      = true;
SHOW_Z       = true;
SHOW_BELTS   = true;
SHOW_PRINTED = true;
SHOW_ACCESSORIES = true;   // thanh do day + gia cuon nhua
SHOW_TRIM = true;          // op trang tri: op goc, nap dong co XY, mat na xe X, nep ranh
LOCK = 90;          // goc chot khoa: 90 = khoa, 0 = mo

yc = yb + YC_OFF;                                  // mat khop xe X
ys = yb + BELT_DY;                                 // duong curoa X
zcar = bed_top - ZCAR_DZ;                          // tam khung ban
NOZZLE = [xc, yb + NOZZLE_DY, NOZZLE_Z];
echo(str("Bec in tai: ", NOZZLE, "  mat ban: ", bed_top, "  tool: ", TOOL));

// ---------- Khung 3030 ----------
module frame() {
    for (x = [FX[0], FX[1] - E]) {
        ext_at([x, FY[0], FZ[0]], "y", SIDE_L);
        ext_at([x, FY[0], TOP - E], "y", SIDE_L);
        ext_at([x, FY[0] + E, MID_Z[0]], "y", MID_L);                         // dam canh giua
        for (y = [FY[0], FY[1] - E]) ext_at([x, y, FZ[0] + E], "z", POST_L);
        ext_at([x, ZP_Y[0], FZ[0] + E], "z", MID_Z[0] - FZ[0] - E);           // tru Z trai/phai
    }
    for (y = [FY[0], FY[1] - E], z = [FZ[0], TOP - E]) ext_at([FX[0] + E, y, z], "x", CROSS_L);
    ext_at([FX[0] + E, FY[1] - E, DOCK_BEAM_Z[0]], "x", CROSS_L);              // dam dock
    ext_at([CX - E / 2, FY[1] - E, FZ[0] + E], "z", DOCK_BEAM_Z[0] - FZ[0] - E);  // tru Z sau
}

// ---------- Cum XY ----------
module xy_motors() {
    for (m = [MOTOR_A, MOTOR_B]) translate([m[0], m[1], MOTOR_FACE_Z]) nema17(MOTOR_BODY);
    translate([MOTOR_A[0], MOTOR_A[1], Z_BA]) gt2_pulley(true);
    translate([MOTOR_B[0], MOTOR_B[1], Z_BB]) gt2_pulley(true);
}
module corner_idler_hw() {
    for (c = [[IDL_BL_A, Z_BA], [IDL_BR_B, Z_BB]]) {
        p = c[0]; z = c[1];
        translate([p[0], p[1], z]) idler();
        color(C_STEEL) {
            zhole(p, 6, MOTOR_PLATE[1], z - 4.25);
            zhole(p, 6, z + 4.25, CAP_Z[0]);
            zhole(p, 5.5, CAP_Z[1], CAP_Z[1] + 3);
        }
    }
}
// v2: 2 ti X phi 10 (thay thanh 3030 + ray), 2 ti Y phi 12 sat mat trong dam canh tren
module x_rods() for (r = XR) translate([XR_X0, yb + YC_OFF + r[0], ZC + r[1]]) rotate([0, 90, 0]) rod(10, XR_L);
module y_rods() for (x = YR_X) translate([x, YR_Y0, YR_Z]) rotate([-90, 0, 0]) rod(12, YR_L);
module y_block_at(i) translate([Y_RAIL_X[i], yb, Y_BLK_FACE]) children();
module y_blocks_printed() { y_block_at(0) y_block("L"); y_block_at(1) y_block("R"); }
module y_bearings() { y_block_at(0) y_block_bearing(); y_block_at(1) mirror([1, 0, 0]) y_block_bearing(); }
module y_blocks() { y_bearings(); if (SHOW_PRINTED) color(C_PETG) y_blocks_printed(); }
module x_beam() x_rods();   // ten cu, giu cho cac che do kiem
module joint_idlers(y0 = yb) {
    xl = Y_RAIL_X[0] + J_IDL_X; xr = Y_RAIL_X[1] - J_IDL_X; y = y0 + BELT_DY;
    translate([xl, y + R_P, Z_BA]) idler(); translate([xl, y - R_P, Z_BB]) idler();
    translate([xr, y - R_P, Z_BA]) idler(); translate([xr, y + R_P, Z_BB]) idler();
}
module joints() {
    translate([Y_RAIL_X[0], yb, Y_BLK_FACE]) xy_joint("L");
    translate([Y_RAIL_X[1], yb, Y_BLK_FACE]) xy_joint("R");
}
module xy_static_printed() { front_idler("L"); front_idler("R"); motor_mount("L"); motor_mount("R"); y_endstop(); }
module xy_static_vitamins() { xy_motors(); corner_idler_hw(); y_endstop_vitamins(); }
module xy_static() {
    y_rods();
    if (SHOW_PRINTED) color(C_PETG) y_rod_clamps();
    xy_static_vitamins();
    translate([IDL_FR_A[0], IDL_FR_A[1], Z_BA]) idler();
    translate([IDL_FL_B[0], IDL_FL_B[1], Z_BB]) idler();
    if (SHOW_PRINTED) color(C_ACCENT) xy_static_printed();
}
module xy_gantry() {
    y_blocks(); x_rods(); joint_idlers();
    if (SHOW_PRINTED) color(C_PETG) joints();
}

// ---------- Xe X, tool, dock ----------
C_CLEAR = [0.92, 0.96, 1.0];   // PETG trong (tam khuech tan logo)
module carriage_dressed(lock) {
    carriage_full(C_PETG, lock);
    if (SHOW_TRIM) { color(C_ACCENT) carriage_cover(); color(C_PETG) intake_grille(); color(C_ACCENT) menpo(); color(C_CLEAR) logo_diffuser(); logo_led(); }
}
module carriage_at() translate([xc, yc, ZC]) carriage_dressed(LOCK);
module active_tool() if (TOOL >= 0) translate([xc, yc, ZC]) tool_full(C_PETG, C_ACCENT, TOOL + 1);
module docked_tools() for (i = [0 : N_TOOL - 1]) if (i != TOOL) translate([tool_x(i), YD, ZC]) tool_full(C_PETG, C_ACCENT, i + 1);
module docks() for (i = [0 : N_TOOL - 1]) translate([tool_x(i), YD, ZC]) { color(C_ACCENT) dock_hood(); dock_pins(); }

// ---------- Curoa CoreXY ----------
module belts() {
    tl = xc - 24; tr = xc + 24;
    xl = Y_RAIL_X[0] + J_IDL_X; xr = Y_RAIL_X[1] - J_IDL_X;
    belt_seg([tl, ys], [xl, ys], Z_BA);
    belt_seg([X_IN_L, ys + R_P], [X_IN_L, IDL_BL_A[1]], Z_BA);
    belt_seg([IDL_BL_A[0], Y_BACK_A], [MOTOR_A[0], Y_BACK_A], Z_BA);
    belt_seg([X_OUT_R, MOTOR_A[1]], [X_OUT_R, IDL_FR_A[1]], Z_BA);
    belt_seg([X_IN_R, IDL_FR_A[1]], [X_IN_R, ys - R_P], Z_BA);
    belt_seg([xr, ys], [tr, ys], Z_BA);
    belt_seg([tl, ys], [xl, ys], Z_BB);
    belt_seg([X_IN_L, ys - R_P], [X_IN_L, IDL_FL_B[1]], Z_BB);
    belt_seg([X_OUT_L, IDL_FL_B[1]], [X_OUT_L, MOTOR_B[1]], Z_BB);
    belt_seg([MOTOR_B[0], Y_BACK_B], [IDL_BR_B[0], Y_BACK_B], Z_BB);
    belt_seg([X_IN_R, IDL_BR_B[1]], [X_IN_R, ys + R_P], Z_BB);
    belt_seg([xr, ys], [tr, ys], Z_BB);
}

// ---------- Truc Z + ban in ----------
module zd_place(d, z = 0) {
    p = d[0]; u = d[1]; v = d[2];
    multmatrix([[u[0], v[0], 0, p[0]], [u[1], v[1], 0, p[1]], [0, 0, 1, z], [0, 0, 0, 1]]) children();
}
// cum phai dat bang ma tran guong (det = -1) nen tu thanh ban in "mirror"
module z_rods() for (d = ZD_ALL) zd_place(d, ZR_Z[0]) translate([ZR_U, 0, 0]) rod(12, ZR_L);
module z_static_printed() for (d = ZD_ALL) zd_place(d) { z_motor_mount(); z_rod_clamps(); }
module z_static() {
    z_rods();
    for (d = ZD_ALL) {
        p = zd_ls(d); translate([p[0], p[1], ZM_FACE]) z_motor_leadscrew();
    }
    if (SHOW_PRINTED) color(C_PETG) z_static_printed();
}
module bed_frame() {
    ext_at([ZD_L[0][0] + 12, ZD_L[0][1] + ZBAR_V - 10, zcar - BED_FR / 2], "x", ZD_R[0][0] - ZD_L[0][0] - 24, BED_FR);
    ext_at([CX + ZBAR_V - 10, ZD_L[0][1] + ZBAR_V + 10, zcar - BED_FR / 2], "y", ZD_B[0][1] - 12 - (ZD_L[0][1] + ZBAR_V + 10), BED_FR);
}
module bed_stack() {
    bz = zcar + BED_FR / 2 + BED_GAP;
    for (p = BED_SUP) color(C_ALU) translate([p[0], p[1], zcar + BED_FR / 2]) cylinder(d = 12, h = BED_GAP);
    color(C_ALU) translate([BED_C[0] - BED_PLATE[0] / 2, BED_C[1] - BED_PLATE[1] / 2, bz]) cube(BED_PLATE);
    color([0.7, 0.2, 0.1]) translate([BED_C[0] - BUILD[0] / 2, BED_C[1] - BUILD[1] / 2, bz - 1.5]) cube([BUILD[0], BUILD[1], 1.5]);
    color([0.1, 0.1, 0.1]) translate([BED_C[0] - BED_PLATE[0] / 2, BED_C[1] - BED_PLATE[1] / 2, bz + BED_PLATE[2]]) cube([BED_PLATE[0], BED_PLATE[1], 0.6]);
}
module z_moving_printed() for (d = ZD_ALL) zd_place(d, zcar) { z_carriage(); z_bearing_cap(); }
module z_bed() {
    for (d = ZD_ALL) {
        zd_place(d, zcar) { z_bearing(); translate([ZLS_UV[0], ZLS_UV[1], -8]) t8_nut(); }
    }
    bed_frame();
    bed_stack();
    if (SHOW_PRINTED) color(C_PETG) z_moving_printed();
}
module bed_group() { bed_frame(); bed_stack(); z_moving_printed(); }

// ---------- Dien tu, chan ----------
module feet() for (x = [FX[0], FX[1] - E], y = [FY[0], FY[1] - E]) translate([x, y, FZ[0]]) foot();
module rear_electronics() elec_tf() {
    electronics_panel();
    elec_vitamins();
    if (SHOW_PRINTED) {
        color(C_PETG) { psu_clip(); for (b = PNL_BOLTS) translate([PNL_X[1], b[0], b[1]]) rotate([0, 90, 0]) panel_spacer(); }
        color(C_ACCENT) { psu_cap(); board_cover(); }
    }
}

// ---------- Op trang tri: op goc, nap dong co XY, nep ranh ----------
module trims_printed() { corner_caps(); xy_motor_cover("L"); xy_motor_cover("R"); }
module trims() { if (SHOW_PRINTED) color(C_ACCENT) trims_printed(); slot_strips(); }

// ---------- Thanh do day + gia cuon nhua ----------
module accessories() {
    umbilical_rods();
    spool_rack_vitamins();
    if (SHOW_PRINTED) {
        color(C_ACCENT) umbilical_clips();
        color(C_PETG) spool_rack_printed();
    }
}

// ---------- Kiem tra va cham (dung voi -D CHECK="...") ----------
CHECK = "";
module statics() { frame(); y_rods(); y_rod_clamps(); xy_static_printed(); xy_static_vitamins(); z_static(); docks(); docked_tools(); }
// Xuat tung nhom cho preview web (dung voi -D GROUP="...")
GROUP = "";
if (GROUP == "static")   { frame(); xy_static(); z_static(); docks(); feet(); rear_electronics(); if (SHOW_ACCESSORIES) accessories(); if (SHOW_TRIM) trims(); }
if (GROUP == "gantry")   xy_gantry();
if (GROUP == "carriage") translate([0, 0, ZC]) carriage_dressed(LOCK);
if (GROUP == "tool")     translate([0, 0, ZC]) tool_full(C_PETG, C_ACCENT);
if (GROUP == "tool_core") translate([0,0,ZC]) tool_core(C_PETG);
for (i=[1:N_TOOL]) if (GROUP == str("cowl_",i)) translate([0,0,ZC]) color(C_ACCENT) tool_cowl(i);
if (GROUP == "bed")      z_bed();
if (GROUP == "config") echo(str("CFG{",
    "\"R_P\":", R_P, ",\"Z_BA\":", Z_BA, ",\"Z_BB\":", Z_BB,
    ",\"X_IN_L\":", X_IN_L, ",\"X_OUT_L\":", X_OUT_L, ",\"X_IN_R\":", X_IN_R, ",\"X_OUT_R\":", X_OUT_R,
    ",\"Y_BACK_A\":", Y_BACK_A, ",\"Y_BACK_B\":", Y_BACK_B,
    ",\"MOTOR_A\":", MOTOR_A, ",\"MOTOR_B\":", MOTOR_B,
    ",\"IDL_BL_A\":", IDL_BL_A, ",\"IDL_BR_B\":", IDL_BR_B, ",\"IDL_FL_B\":", IDL_FL_B, ",\"IDL_FR_A\":", IDL_FR_A,
    ",\"TH_HALF\":", 24, ",\"JX_L\":", Y_RAIL_X[0] + J_IDL_X, ",\"JX_R\":", Y_RAIL_X[1] - J_IDL_X, ",\"BELT_DY\":", BELT_DY,
    ",\"X_RAIL_Z\":", ZC + XR[0][1], ",\"YC_OFF\":", YC_OFF, ",\"NOZZLE_DY\":", NOZZLE_DY, ",\"NOZZLE_Z\":", NOZZLE_Z, ",\"ZC\":", ZC,
    ",\"YD\":", YD, ",\"YC_SAFE\":", YC_SAFE, ",\"YC_MIN\":", YC_MIN, ",\"TOOL_X\":", [for (i = [0 : N_TOOL - 1]) tool_x(i)],
    ",\"ZCAR_DZ\":", ZCAR_DZ, ",\"BED_MIN\":", BED_TOP_MIN, ",\"BED_MAX\":", BED_TOP_MAX,
    ",\"BUILD0\":", [BUILD_X0, BUILD_Y0], ",\"BUILD\":", BUILD, ",\"CX\":", CX, ",\"XC_MIN\":", XC_MIN, ",\"XC_MAX\":", XC_MAX,
    ",\"BED_C\":", BED_C, ",\"BED_SUP\":", BED_SUP, ",\"PROBE\":", PRB - [0, T_AX_Y], "}"));   // PROBE = cam bien so voi dau phun (PRB trong carriage.scad)

if (CHECK == "" && GROUP == "") {
    if (SHOW_FRAME) frame();
    if (SHOW_XY) { xy_static(); xy_gantry(); carriage_at(); active_tool(); docks(); docked_tools(); }
    if (SHOW_BELTS) belts();
    if (SHOW_Z) { z_static(); z_bed(); }
    feet();
    rear_electronics();
    if (SHOW_ACCESSORIES) accessories();
    if (SHOW_TRIM) trims();
}
// xe X + tool dang gan voi moi thu dung yen (khung, cum XY, cum Z, dock, tool dang do)
if (CHECK == "carriage") intersection() { union() { carriage_at(); active_tool(); } union() { statics(); joints(); x_rods(); y_blocks(); } }
// khop dong hoc: xe X voi tool dang gan (chi duoc cham mat)
if (CHECK == "coupling") intersection() { carriage_at(); active_tool(); }
// chi tiet in cua tool / xe X voi linh kien that cua chinh no
if (CHECK == "tool_parts") intersection() { tool_printed(1); tool_vitamins(); }
if (CHECK == "carriage_parts") intersection() { union() { carriage_printed(); carriage_cover(); intake_grille(); menpo(); logo_diffuser(); } carriage_vitamins(); }
if (CHECK == "menpo_fit") intersection() { menpo(); union() { intake_grille(); logo_diffuser(); carriage_cover(); } }
// v2: noi vong bi X, vong bi, ti X voi xe X (chi cham mat); khoi vong bi Y voi vong bi; ti voi kep
if (CHECK == "x_cradle") intersection() { union() { x_carriage(); carriage_cover(); menpo(); intake_grille(); logo_diffuser(); } union() { x_bearings(); translate([-xc, -yc, -ZC]) x_rods(); } }
if (CHECK == "rod_fit") union() {
    intersection() { y_blocks_printed(); y_bearings(); }
    intersection() { y_rod_clamps(); y_rods(); }
    intersection() { z_static_printed(); union() { z_rods(); for (d = ZD_ALL) { p = zd_ls(d); translate([p[0], p[1], ZM_FACE]) z_motor_leadscrew(); } } }
    intersection() { z_moving_printed(); for (d = ZD_ALL) zd_place(d, zcar) z_bearing(); }
    intersection() { joints(); x_rods(); }
}
// duong thao xe X: xe nhac 10 mm roi lui ra sau 45 mm khong duoc cham ti + vong bi (khong tinh mat na)
if (CHECK == "x_lift") intersection() {
    for (dy = [0 : 5 : 45]) translate([0, dy, 10]) x_carriage();
    union() { x_bearings(); for (r = XR) translate([-60, r[0], r[1]]) rotate([0, 90, 0]) cylinder(d = 10, h = 120); }
}
if (CHECK == "grille_fit") intersection() { intake_grille(); union() { carriage_cover(); logo_diffuser(); carriage_printed(); } }
if (CHECK == "cover_fit") intersection() { carriage_cover(); union() { carriage_printed(); logo_diffuser(); } }
// Kiem duong lap va tiep xuc noi bo
if (CHECK == "spool_fit") intersection() { spool_rack_printed(); union() { sr_axles(); sr_bearings(); } }
if (CHECK == "spool_bolts") spool_bolt_check();
if (CHECK == "dock_bolts") dock_bolt_check();
if (CHECK == "tool_fit") union() {
    intersection() { tool_plate(); v6_clamp(); }
    intersection() { union() { tool_plate(); v6_clamp(); } tool_cowl(); }
}
if (CHECK == "hub_fit") intersection() { hub_sweep(); x_carriage(); }
if (CHECK == "carriage_bolts") intersection() { carriage_bolts(); carriage_vitamins(); }
if (CHECK == "duct_fit") intersection() { x_carriage(); part_duct(); }
// khop XY voi khung va chi tiet goc
if (CHECK == "joint") intersection() { joints(); union() { frame(); xy_static_printed(); xy_static_vitamins(); } }
// gantry (khop, thanh X, ray X, idler, block Y) voi phan dung yen
if (CHECK == "gantry") intersection() { union() { joints(); joint_idlers(); y_blocks(); x_rods(); } statics(); }
if (CHECK == "beam") intersection() { union() { joints(); joint_idlers(); } union() { y_blocks(); } }
if (CHECK == "joint_idlers") intersection() { joints(); joint_idlers(); }
if (CHECK == "front_idlers") intersection() { union() { front_idler("L"); front_idler("R"); } union() {
    translate([IDL_FR_A[0], IDL_FR_A[1], Z_BA]) idler(); translate([IDL_FL_B[0], IDL_FL_B[1], Z_BB]) idler(); } }
if (CHECK == "belts") intersection() { belts(); union() { joints(); x_rods(); y_blocks(); y_rods(); y_rod_clamps(); xy_static_printed(); frame(); carriage_at(); } }
if (CHECK == "corner") intersection() { union() { motor_mount("L"); motor_mount("R"); } xy_static_vitamins(); }
// tool trong dock voi tay dock + chot (chi duoc cham mat), va tool lan can
if (CHECK == "dock") intersection() { docked_tools(); union() { frame(); docks(); xy_static_printed(); xy_static_vitamins(); z_static(); } }
if (CHECK == "dock_tools") for (i = [0 : N_TOOL - 2]) intersection() {
    translate([tool_x(i), YD, ZC]) tool_full(C_PETG, C_ACCENT, i + 1); translate([tool_x(i + 1), YD, ZC]) tool_full(C_PETG, C_ACCENT, i + 2); }
// cum ban voi khung, cum Z dung yen, tool dang do
if (CHECK == "bed") intersection() { bed_group(); union() { frame(); z_static(); docks(); docked_tools(); } }
// ban voi xe X + tool dang gan (ban cao nhat: chi cham dau bec)
if (CHECK == "bed_tool") intersection() { bed_group(); union() { carriage_at(); active_tool(); } }
// ga + cong tac Y voi khung, idler truoc, curoa (chi duoc cham mat ap tru)
if (CHECK == "endstop") intersection() { union() { y_endstop(); y_endstop_vitamins(); } union() { frame(); front_idler("L"); belts(); y_rods(); y_rod_clamps(); } }
// thanh do day + gia cuon nhua voi khung va moi thu dung yen (chi duoc cham mat ap khung)
if (CHECK == "accessories") intersection() { accessories(); union() { frame(); xy_static_printed(); xy_static_vitamins(); z_static(); docks(); docked_tools(); feet(); rear_electronics(); } }
// cuon nhua voi ga, vong chan, ong PTFE; ong PTFE voi cuon va ga
if (CHECK == "spools") intersection() { sr_spools(); union() { sr_holders(); sr_ptfe(); sr_collars(); } }
if (CHECK == "ptfe") intersection() { sr_ptfe(); union() { sr_spools(); sr_axles(); spool_rack_printed(); frame(); } }
// op goc + nap dong co XY voi moi thu dung yen (chi duoc cham mat ap khung)
if (CHECK == "trim") intersection() { trims_printed(); union() { frame(); xy_static_printed(); xy_static_vitamins(); z_static(); docks(); docked_tools(); feet(); rear_electronics(); accessories(); } }
// dien tu voi khung
if (CHECK == "rear") intersection() { elec_tf() union() { electronics_panel(); elec_vitamins(); psu_clip(); psu_cap(); board_cover(); }
                                      union() { frame(); z_static(); feet(); docks(); docked_tools(); accessories(); } }
if (CHECK == "rear_parts") intersection() { union() { psu_clip(); psu_cap(); board_cover(); electronics_panel(); } elec_vitamins(); }
