// Khop XY (L va R doi xung guong). In PETG.
// Goc local: x = 0 o truc khop (Y_RAIL_X), z = 0 o mat duoi khoi vong bi Y (Y_BLK_FACE), khop treo xuong (z am).
// +x huong vao trong may, +y huong ra sau, y = 0 o tam khoi vong bi Y (= yb).
// Chuc nang: bat duoi khoi vong bi Y (4 vit M3 tu duoi), kep dau 2 ti X phi 10 (kep bo doi + vit M3), giu 2 idler CoreXY.
// Thao ca cum gantry: noi 4 vit M3 moi ben, ha khop + ti X + xe X xuong, khoi vong bi Y o lai tren ti.
include <../config.scad>
include <../lib/util.scad>

SIDE = "L";

J_Y    = [-26, 42];
J_IDL  = [[J_IDL_X, BELT_DY + R_P], [J_IDL_X, BELT_DY - R_P]];   // [0]: idler A ben trai, [1]: idler B ben trai
J_END_X = [36, J_X[1]];     // tam dau: dau thanh X ap vao mat x = 44
// 2 ti X trong he khop: y = y xe - ... (he xe X lech YC_OFF), z = ZC + z xe - Y_BLK_FACE
JR = [for (r = XR) [r[0] + YC_OFF, ZC + r[1] - Y_BLK_FACE]];   // [[-12, -39], [17, -43]]
JR_X0 = XR_X0 - Y_RAIL_X[0];                                  // 30: dau ti X trong khop
JR_BOSS = 7.5;
JR_BOLT = [[J_Y[0], -4, -9], [J_Y[1], 10, 14]];               // vit kep: [mat vao, mut lo, dau insert]
JR_BOLT_X = J_END_X[0] + 2;                                 // lech vao trong, tranh goc vat truoc
J_BOT  = J_BOX[0];
JR_BOLT_Z = J_BOT + 6;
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
            for (r = JR) xhole(r, 2 * JR_BOSS, JR_X0, J_END_X[0] + EPS);        // o om dau ti X
        }
        // truc idler M3: dau vit tren de (chim trong khoi vong bi Y), oc cay nong ep tu duoi vao tam PL1
        // (ep truoc khi lap ti X)
        for (p = J_IDL) {
            zhole(p, M3, J_PL1[0] - 1, 1);
            zhole(p, M3_INSERT, J_PL1[0] - 0.01, J_PL1[0] + 4);
        }
        zhole(idl_a, 21, J_GA[0], J_GA[1]);
        zhole(idl_b, 21, J_GB[0], J_GB[1]);
        // 4 vit M3 len block Y, lo luon tu duoi cho luc giac
        for (sx = [-1, 1], sy = [-1, 1]) {
            p = [sx * 10, sy * 10];
            zhole(p, M3, J_BASE[0] - 1, 1);
            zhole(p, 6.6, J_BOT - 1, J_BASE[0]);
        }
        // 2 ti X phi 10: lo xuyen tam dau, kep bo doi (khe doc tu ti xuong day) + vit M3 x 25 ngang theo y
        for (r = JR) {
            xhole(r, 10.15, JR_X0 - 1, J_END_X[1] + 1);
            span([JR_X0 - 1, J_END_X[1] + 1], [r[0] - 0.75, r[0] + 0.75], [J_BOT - 1, r[1]]);
        }
        for (b = JR_BOLT) {
            s = sign(b[1] - b[0]);
            yhole([JR_BOLT_X, JR_BOLT_Z], M3, min(b[0], b[1]) - (s > 0 ? 1 : 0), max(b[0], b[1]) + (s > 0 ? 0 : 1));
            yhole([JR_BOLT_X, JR_BOLT_Z], M3_HEAD + 0.3, s > 0 ? b[0] - 1 : b[0] - 4, s > 0 ? b[0] + 4 : b[0] + 1);
            yhole([JR_BOLT_X, JR_BOLT_Z], M3_INSERT, min(b[1], b[2]), max(b[1], b[2]));
        }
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
