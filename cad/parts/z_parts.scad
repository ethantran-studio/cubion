// Chi tiet truc Z (3 cum giong nhau: trai, phai, sau-giua). In PETG.
// Moi cum: ray MGN12 400 tren tru 3030 dung, vit T8 350 lien dong co o duoi, xe Z noi block voi khung ban 2020.
// He toa do local cua moi cum: goc tai tam mat block, u = huong vao trong may, v = ngang, z = dung.
// Cum phai la ban soi guong cua cum trai (in ban "mirror").
include <../config.scad>
include <../lib/util.scad>

PART = "z_carriage";

ZC_PL  = [0, 8];                     // tam xe Z (u)
SL_U   = [8, 40];                    // ong om dau thanh 2020
SL_V   = [ZBAR_V - 14, ZBAR_V + 14];
NUT_UV = ZLS_UV;
ARM_Z  = [-14, -8];                  // tay do dai oc T8 (mat bich tren z = -8)

// Dat chi tiet theo cum Z: d = [goc (x, y), u, v]; z = cao do goc
module zd_frame(d, z = 0) {
    p = d[0]; u = d[1]; v = d[2];
    multmatrix([[u[0], v[0], 0, p[0]], [u[1], v[1], 0, p[1]], [0, 0, 1, z], [0, 0, 0, 1]]) children();
}

// Xe Z: z = 0 tai tam thanh khung ban
module z_carriage() chamfer_env([0, SL_U[1]], [NUT_UV[1] - 13, SL_V[1]], [-30, 30], 2) z_carriage_raw();
module z_carriage_raw() {
    difference() {
        union() {
            span(ZC_PL, [-18, SL_V[1]], [-30, 30]);                                  // tam ap block
            span(SL_U, SL_V, [-14, 14]);                                             // ong om thanh 2020
            span([ZC_PL[1] - EPS, NUT_UV[0] + 13], [NUT_UV[1] - 13, -12], ARM_Z);    // tay do dai oc
            hull() {                                                                 // gan tay
                span([ZC_PL[1] - EPS, ZC_PL[1]], [NUT_UV[1] - 13, -12], [ARM_Z[0], 14]);
                span([ZC_PL[1] - EPS, NUT_UV[0]], [-16, -12], ARM_Z);
            }
        }
        // 4 vit M3 vao block Z, dau chim o mat ngoai
        for (sv = [-1, 1], sz = [-1, 1]) {
            xhole([sv * BLK_HB / 2, sz * BLK_HC / 2], M3, -1, ZC_PL[1] + 1);
            xhole([sv * BLK_HB / 2, sz * BLK_HC / 2], M3_HEAD + 0.3, ZC_PL[1] - 3, ZC_PL[1] + 30);
        }
        // long ong: thanh 2020 cam vao, 2 vit M5 tren/duoi vao ranh, 1 vit M5 doc truc qua tam
        span([12, SL_U[1] + 1], [ZBAR_V - 10.2, ZBAR_V + 10.2], [-10.2, 10.2]);
        for (s = [-1, 1]) zhole([28, ZBAR_V], M5, s > 0 ? 9 : -15, s > 0 ? 15 : -9);
        xhole([ZBAR_V, 0], M5, -1, 13);
        xhole([ZBAR_V, 0], M5_HEAD, -1, 4);
        // dai oc T8: lo than 10.5 + 4 vit M3 tren vong 16
        zhole(NUT_UV, 10.8, ARM_Z[0] - 1, ARM_Z[1] + 1);
        for (a = [45 : 90 : 315]) zhole(NUT_UV + 8 * [cos(a), sin(a)], M3, ARM_Z[0] - 1, ARM_Z[1] + 1);
    }
}

// Ga dong co Z: tam ngang tren mat dong co + vach dung bat vao dam duoi (2 vit M6). z the gioi.
MM_U = [-13, NUT_UV[0] + 23];
MM_V = [NUT_UV[1] - 23, -12];
module z_motor_mount() chamfer_env(MM_U, MM_V, [FZ[0], ZM_FACE + 6], 2) z_motor_mount_raw();
module z_motor_mount_raw() {
    difference() {
        union() {
            span(MM_U, MM_V, [ZM_FACE, ZM_FACE + 6]);
            span([MM_U[0], MM_U[0] + 6], MM_V, [FZ[0], ZM_FACE + 6]);
            for (v = [MM_V[0], MM_V[1] - 5]) difference() {
                hull() {
                    span([MM_U[0], MM_U[0] + 6], [v, v + 5], [FZ[0], ZM_FACE + 6]);
                    span([MM_U[0], MM_U[0] + 20], [v, v + 5], [ZM_FACE, ZM_FACE + 6]);
                }
                span([NUT_UV[0] - 21.65, MM_U[1]], [v - 1, v + 6], [FZ[0] - 1, ZM_FACE]);   // tranh than dong co Z (truoc day an vao 234 mm3)
            }
        }
        zhole(NUT_UV, 23, ZM_FACE - 1, ZM_FACE + 7);
        for (su = [-1, 1], sv = [-1, 1]) zhole(NUT_UV + [su, sv] * 15.5, M3, ZM_FACE - 1, ZM_FACE + 7);
        for (v = [MM_V[0] + 12, MM_V[1] - 12]) {
            xhole([v, FZ[0] + E / 2], MF, MM_U[0] - 1, MM_U[0] + 7);
            xhole([v, FZ[0] + E / 2], MF_HEAD + 0.5, MM_U[0] + 6, MM_U[0] + 40);
        }
    }
}

module z_print(part = PART) {
    if (part == "z_carriage")        rotate([0, -90, 0]) z_carriage();                 // mat ap block xuong ban
    if (part == "z_carriage_mirror") rotate([0, -90, 0]) mirror([0, 1, 0]) z_carriage();
    if (part == "z_motor_mount")     translate([0, 0, -MM_U[0]]) rotate([0, -90, 0]) z_motor_mount();   // vach dung up xuong ban
}

z_print();
