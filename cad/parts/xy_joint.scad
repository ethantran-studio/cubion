// Khop XY (L va R doi xung guong). In PETG.
// Goc local: tam mat block MGN12H truc Y (z = Y_BLK_FACE), block o tren, khop treo xuong (z am).
// +x huong vao trong may, +y huong ra sau, y = 0 o tam block Y = tam thanh X.
// Chuc nang: bat duoi block Y, om dau thanh X 3030 (vit M8 doc truc), giu 2 idler CoreXY.
include <../config.scad>
include <../lib/util.scad>

SIDE = "L";

J_Y    = [-26, 42];
J_IDL  = [[J_IDL_X, BELT_DY + R_P], [J_IDL_X, BELT_DY - R_P]];   // [0]: idler A ben trai, [1]: idler B ben trai
J_END_X = [36, J_X[1]];     // tam dau: dau thanh X ap vao mat x = 44
BEAM_Y = [-E / 2, E / 2];
BEAM_ZC = X_BEAM_ZC - Y_BLK_FACE;   // -49
J_BOT  = J_BOX[0];
SPINES = [[J_X[0], J_X[0] + 4], [13.5, 17.5]];   // song ngoai, song giua (tranh soi curoa x 8.5 / 21.5)

module xy_joint_body(side) chamfer_env(J_X, J_Y, [J_BOT, 0], 3) xy_joint_body_raw(side);
module xy_joint_body_raw(side) {
    idl_a = side == "L" ? J_IDL[0] : J_IDL[1];
    idl_b = side == "L" ? J_IDL[1] : J_IDL[0];
    difference() {
        union() {
            span(J_X, J_Y, J_BASE);
            for (pl = [J_PL2, J_PL1]) span(J_X, J_Y, pl);
            span(J_X, J_Y, [J_BOT, J_BOT + 5]);                              // day hop
            span(J_X, [J_Y[0], J_Y[0] + 3], J_BOX);                          // vo truoc hop
            span(J_END_X, J_Y, J_BOX);                                        // tam dau thanh X, keo het chieu sau de lam mat gat cong tac X
            for (x = SPINES) span(x, J_Y, [J_BOT, 0]);
            zhole(idl_a, 8, J_GB[0] - EPS, J_GB[1] + EPS);                   // tru dem o khe khong co idler
            zhole(idl_b, 8, J_GA[0] - EPS, J_GA[1] + EPS);
        }
        // truc idler M3: dau vit tren de, dai oc trong hoc mat duoi tam PL1 (vao tu hop)
        for (p = J_IDL) {
            zhole(p, M3, J_PL1[0] - 1, 1);
            nut_trap_z(p, J_PL1[0] - 0.01, 2.8);
        }
        zhole(idl_a, 21, J_GA[0], J_GA[1]);
        zhole(idl_b, 21, J_GB[0], J_GB[1]);
        // 4 vit M3 len block Y, lo luon tu duoi cho luc giac
        for (sx = [-1, 1], sy = [-1, 1]) {
            p = [sx * BLK_HB / 2, sy * BLK_HC / 2];
            zhole(p, M3, J_BASE[0] - 1, 1);
            zhole(p, 6.6, J_BOT - 1, J_BASE[0]);
        }
        // M8 x 30 doc truc vao lo tam dau thanh 3030 (taro M8); dau vit trong hop, luc giac vao tu phia sau
        xhole([0, BEAM_ZC], M8, J_END_X[0] - 1, J_END_X[1] + 1);
        // vat goc truoc-trong cho nhe
        translate([J_X[1], J_Y[0], -30]) rotate([0, 0, 45]) cube([10, 10, 80], center = true);
    }
}

module xy_joint(side = "L") {
    if (side == "L") xy_joint_body("L");
    else mirror([1, 0, 0]) xy_joint_body("R");
}

// Huong in: mat truoc (y = -26) up xuong ban
module xy_joint_print(side = SIDE) translate([0, 0, -J_Y[0]]) rotate([90, 0, 0]) xy_joint(side);

xy_joint_print();
