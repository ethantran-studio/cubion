// Chi tiet truc Z (3 cum giong nhau: trai, phai, sau-giua). In PETG.
// Moi cum: ti phi 12 dai 330 song song tru 3030 dung (2 kep bo doi, rod_parts.scad), vong bi LM12LUU,
// vit T8 300 lien dong co o duoi, xe Z noi vong bi voi khung ban 2020.
// He toa do local cua moi cum: goc cach mat tru ZD_FACE, u = huong vao trong may, v = ngang, z = dung.
// Vong bi kep giua xe Z va nap (z_bearing_cap) bang 4 vit M3: noi 4 vit la keo ca ban ra, ti va vong bi o lai.
// Cum phai la ban soi guong cua cum trai (in ban "mirror").
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "z_carriage";

ZC_PL  = [ZR_U + 0.3, 15];           // nua o vong bi phia xe (u)
ZC_CAP = [-ZD_FACE + 1, ZR_U - 0.3]; // nap o vong bi (phia tru)
ZC_V   = [-23, 23];
ZC_BOLTS = [for (v = [-18.5, 18.5], z = [-22, 22]) [v, z]];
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
module z_carriage() chamfer_env([ZC_PL[0], SL_U[1]], [NUT_UV[1] - 13, SL_V[1]], [-30, 30], 2) z_carriage_raw();
module z_carriage_raw() {
    difference() {
        union() {
            span(ZC_PL, ZC_V, [-30, 30]);                                            // nua o vong bi
            span(ZC_PL, [ZC_V[1] - EPS, SL_V[1]], [-14, 14]);
            span(SL_U, SL_V, [-14, 14]);                                             // ong om thanh 2020
            span([ZC_PL[1] - EPS, NUT_UV[0] + 13], [NUT_UV[1] - 13, -12], ARM_Z);    // tay do dai oc
            hull() {                                                                 // gan tay
                span([ZC_PL[1] - EPS, ZC_PL[1]], [NUT_UV[1] - 13, -12], [ARM_Z[0], 14]);
                span([ZC_PL[1] - EPS, NUT_UV[0]], [-16, -12], ARM_Z);
            }
        }
        // o vong bi LM12LUU + 4 vit M3 x 16 tu mat trong vao oc cay o nap
        zhole([ZR_U, 0], LM12L[1] + 0.2, -31, 31);
        for (b = ZC_BOLTS) {
            xhole(b, M3, ZC_PL[0] - 1, ZC_PL[1] + 1);
            xhole(b, M3_HEAD + 0.3, ZC_PL[1] - 4, ZC_PL[1] + 30);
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

module z_bearing_cap() chamfer_env(ZC_CAP, ZC_V, [-30, 30], 2) difference() {
    span(ZC_CAP, ZC_V, [-30, 30]);
    zhole([ZR_U, 0], LM12L[1] + 0.2, -31, 31);
    for (b = ZC_BOLTS) {
        xhole(b, M3, ZC_CAP[0] - 1, ZC_CAP[1] + 1);
        xhole(b, M3_INSERT, ZC_CAP[1] - 5.5, ZC_CAP[1] + 1);
    }
}
module z_bearing() translate([ZR_U, 0, 0]) lm_bearing(LM12L);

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
                span([NUT_UV[0] - 21.65, MM_U[1]], [v - 1, v + 6], [FZ[0] - 1, ZM_FACE]);   // v2: tranh than dong co (v1 an vao 234 mm3)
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
    if (part == "z_carriage")        translate([0, 0, -ZC_PL[0]]) rotate([0, -90, 0]) z_carriage();                 // mat ap block xuong ban
    if (part == "z_carriage_mirror") translate([0, 0, -ZC_PL[0]]) rotate([0, -90, 0]) mirror([0, 1, 0]) z_carriage();
    if (part == "z_bearing_cap")     translate([0, 0, -ZC_CAP[0]]) rotate([0, -90, 0]) z_bearing_cap();   // mat ap tru xuong ban
    if (part == "z_motor_mount")     translate([0, 0, -MM_U[0]]) rotate([0, -90, 0]) z_motor_mount();   // vach dung up xuong ban
}

z_print();
