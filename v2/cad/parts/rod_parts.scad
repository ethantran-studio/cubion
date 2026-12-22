// Chi tiet giu ti truot (v2). In PETG.
//  - y_block L/R  : khoi vong bi Y (LM12LUU), ke kep bo doi; bat len khop XY bang 4 vit M3 tu duoi (he toa do khop)
//  - y_rod_clamp  : kep dau ti Y, bat vao mat trong dam truoc/sau tren (1 vit M6 + luoi khoa vao ranh), toa do the gioi
//  - z_rod_clamp  : kep dau ti Z tren/duoi, om mat ben tru Z (1 vit M6 vao ranh ben), he toa do cum Z (u, v, z)
// Moi kep: lo ti + khe bo doi + 1 vit M3 vao oc cay nong. Noi vit M3 la rut duoc ti, khong can ep.
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "y_block";
SIDE = "L";

// ---------- Khoi vong bi Y (he khop: x vao trong, z = 0 o Y_BLK_FACE) ----------
YB_R  = [YR_X[0] - Y_RAIL_X[0], YR_Z - Y_BLK_FACE];   // tam ti (29, 28)
YB_RO = LM12L[1] / 2 + 3;                              // 13.5
YB_Y  = [-LM12L[2] / 2 - 1, LM12L[2] / 2 + 1];         // dai 59
YB_X  = [-13, YB_R[0] + YB_RO];
YB_BASE = TOP - E - Y_BLK_FACE - 0.5;                  // 12.5: de ho duoi dam canh 0.5
YB_EAR = [YB_X[1] - EPS, YB_X[1] + 8];
YB_EAR_Z = [YB_R[1] - 8, YB_R[1] + 8];
YB_EAR_BOLTS = [for (y = [-18, 18]) [(YB_EAR[0] + YB_EAR[1]) / 2, y]];
YB_IDL = [[J_IDL_X, BELT_DY + R_P], [J_IDL_X, BELT_DY - R_P]];   // dau vit idler tren mat khop
module y_block_raw() difference() {
    union() {
        span(YB_X, [-16, 16], [0, YB_BASE]);                          // de 4 vit
        span([YB_R[0] - 6, YB_R[0] + 6], YB_Y, [0, YB_R[1]]);         // gan doc duoi o
        span([YB_R[0] - YB_RO, YB_X[1]], [-16, 16], [0, YB_R[1]]);
        yhole(YB_R, 2 * YB_RO, YB_Y[0], YB_Y[1]);
        span(YB_EAR, YB_Y, YB_EAR_Z);
    }
    yhole(YB_R, LM12L[1] + 0.2, YB_Y[0] - 1, YB_Y[1] + 1);
    // khe bo doi phia trong + 2 vit M3 x 16 dung (dau tren, oc cay o tai duoi)
    span([YB_R[0], YB_EAR[1] + 1], [YB_Y[0] - 1, YB_Y[1] + 1], [YB_R[1] - 0.75, YB_R[1] + 0.75]);
    for (b = YB_EAR_BOLTS) {
        zhole(b, M3, YB_EAR_Z[0] - 1, YB_EAR_Z[1] + 1);
        zhole(b, M3_HEAD + 0.3, YB_EAR_Z[1] - 3, YB_EAR_Z[1] + 1);
        zhole(b, M3_INSERT, YB_EAR_Z[0] - 1, YB_EAR_Z[0] + 5);
    }
    // 4 oc cay M3 (ep tu tren) cho 4 vit tu khop XY len
    for (sx = [-1, 1], sy = [-1, 1]) {
        zhole([sx * 10, sy * 10], M3, -1, YB_BASE + 1);
        zhole([sx * 10, sy * 10], M3_INSERT, YB_BASE - 5.5, YB_BASE + 1);
    }
    for (p = YB_IDL) zhole(p, 7, -1, 3.5);   // ho dau vit idler
}
module y_block_body() chamfer_env([YB_X[0], YB_EAR[1]], YB_Y, [0, YB_R[1] + YB_RO], 2) y_block_raw();
module y_block(side = "L") { if (side == "L") y_block_body(); else mirror([1, 0, 0]) y_block_body(); }
module y_block_bearing() translate([YB_R[0], 0, YB_R[1]]) rotate([90, 0, 0]) lm_bearing(LM12L);

// ---------- Kep ti Y (the gioi, ve cho goc truoc-trai) ----------
YK_X = [E + 0.5, E + 36];
YK_Y = [YR_Y[0], YR_Y[0] + YC_W];
YK_Z = [YR_Z - 13, YR_Z + 13];
YK_M6_X = YR_X[0] + 14;              // 58: vit M6 vao ranh mat sau dam truoc tren
YK_PINCH_Z = YR_Z + 8.5;
module y_rod_clamp_fl() chamfer_env(YK_X, [YK_Y[0] - 2, YK_Y[1]], YK_Z, 1.5) difference() {
    union() {
        span(YK_X, YK_Y, YK_Z);
        span([YR_X[0] + 7, YK_X[1]], [YK_Y[0] - 2, YK_Y[0] + EPS], [YR_Z - 3.8, YR_Z + 3.8]);   // luoi khoa vao ranh dam
    }
    yhole([YR_X[0], YR_Z], 12.15, YK_Y[0] - 3, YK_Y[1] + 1);
    span([YR_X[0] - 0.75, YR_X[0] + 0.75], [YK_Y[0] - 3, YK_Y[1] + 1], [YR_Z, YK_Z[1] + 1]);     // khe bo doi
    xhole([(YK_Y[0] + YK_Y[1]) / 2, YK_PINCH_Z], M3, YK_X[0] + 2, YK_X[1] + 1);
    xhole([(YK_Y[0] + YK_Y[1]) / 2, YK_PINCH_Z], M3_HEAD + 0.3, YK_X[1] - 3, YK_X[1] + 1);
    xhole([(YK_Y[0] + YK_Y[1]) / 2, YK_PINCH_Z], M3_INSERT, YK_X[0] + 2, YR_X[0] - 4);
    yhole([YK_M6_X, YR_Z], MF, YK_Y[0] - 3, YK_Y[1] + 1);
    yhole([YK_M6_X, YR_Z], MF_HEAD + 0.5, YK_Y[0] + 6, YK_Y[1] + 1);
}
// 4 goc: truoc-trai (goc), truoc-phai (guong x), sau-phai (xoay 180), sau-trai (xoay 180 + guong)
module y_rod_clamp_at(i) {
    if (i == 0) y_rod_clamp_fl();
    if (i == 1) translate([FRAME_W, 0, 0]) mirror([1, 0, 0]) y_rod_clamp_fl();
    if (i == 2) translate([FRAME_W, FY[1], 0]) rotate([0, 0, 180]) y_rod_clamp_fl();
    if (i == 3) translate([0, FY[1], 0]) mirror([1, 0, 0]) rotate([0, 0, 180]) y_rod_clamp_fl();
}
module y_rod_clamps() for (i = [0 : 3]) y_rod_clamp_at(i);

// ---------- Kep ti Z (he cum: u vao trong, v ngang, z the gioi) ----------
ZK_U = [-ZD_FACE, ZR_U + 11.5];
ZK_V = [-10, 15 + 8];
ZK_PINCH_U = ZR_U + 9;
module z_rod_clamp(z0) chamfer_env(ZK_U, ZK_V, [z0, z0 + ZK_H], 1) difference() {
    union() {
        span(ZK_U, [ZK_V[0], 15], [z0, z0 + ZK_H]);
        span([-ZD_FACE - E + 4, ZK_U[1]], [15, ZK_V[1]], [z0, z0 + ZK_H]);   // tai om mat ben tru
    }
    zhole([ZR_U, 0], 12.15, z0 - 1, z0 + ZK_H + 1);
    span([ZR_U, ZK_U[1] + 1], [-0.75, 0.75], [z0 - 1, z0 + ZK_H + 1]);       // khe bo doi
    zc = z0 + ZK_H / 2;
    yhole([ZK_PINCH_U, zc], M3, ZK_V[0] - 1, 10);
    yhole([ZK_PINCH_U, zc], M3_HEAD + 0.3, ZK_V[0] - 1, ZK_V[0] + 3);
    yhole([ZK_PINCH_U, zc], M3_INSERT, 3, 10);
    // vit M6 x 10 + con truot vao ranh mat ben tru (u = -ZD_FACE - E/2)
    yhole([-ZD_FACE - E / 2, zc], MF, 14, ZK_V[1] + 1);
    yhole([-ZD_FACE - E / 2, zc], MF_HEAD + 0.5, 19, ZK_V[1] + 1);
}
module z_rod_clamps() { z_rod_clamp(ZR_Z[0]); z_rod_clamp(ZR_Z[1] - ZK_H); }

module rod_print(part = PART, side = SIDE) {
    if (part == "y_block") translate([0, 0, -YB_Y[0]]) rotate([90, 0, 0]) y_block(side);                     // mat truoc up ban, lo vong bi dung
    if (part == "y_rod_clamp") translate([0, 0, YK_Y[1]]) rotate([-90, 0, 0]) translate([-YK_X[0], 0, -YK_Z[0]]) y_rod_clamp_fl();
    if (part == "y_rod_clamp_mirror") translate([0, 0, YK_Y[1]]) rotate([-90, 0, 0]) translate([YK_X[1], 0, -YK_Z[0]]) mirror([1, 0, 0]) y_rod_clamp_fl();
    if (part == "z_rod_clamp") translate([0, 0, -ZR_Z[0]]) z_rod_clamp(ZR_Z[0]);
    if (part == "z_rod_clamp_mirror") translate([0, 0, -ZR_Z[0]]) mirror([0, 1, 0]) z_rod_clamp(ZR_Z[0]);
}

rod_print();
