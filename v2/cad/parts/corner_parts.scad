// Chi tiet goc cua CoreXY, treo duoi khung tren. In PETG. Toa do the gioi (world).
//  - front_idler L/R : khoi idler truoc, treo duoi dam truoc, lo dai de keo lui cang curoa
//  - motor_mount L/R : khoi goc sau: tam do dong co + nap, bat vao tru sau va dam sau tren; dong co treo duoi tam
include <../config.scad>
include <../lib/util.scad>

PART = "front_idler";
SIDE = "L";

TB = TOP - E;   // mat duoi dam tren

// ---------- Idler truoc ----------
// Ve cho ben trai; ben phai = soi guong qua x = FRAME_W / 2 voi khe curoa A.
// Mat tren ap duoi dam canh + dam truoc. 2 vit M6 vao ranh duoi dam truoc qua lo dai 3 mm:
// noi vit, keo khoi ra sau, siet lai de cang curoa.
FI_TAB_X = [E + 2, FI_X_L[1]];       // tai duoi dam truoc (ngoai tru truoc)
FI_BOLTS = [[38.5, FY[0] + E / 2], [50, FY[0] + E / 2]];
FI_TRAVEL = 3;
module front_idler_left(gap) chamfer_env(FI_X_L, [0.5, FI_Y[1]], [gap[0] - 4.5, TB], 3) front_idler_left_raw(gap);
module front_idler_left_raw(gap) {
    idl = IDL_FL_B;
    g0 = gap[0] - 0.5; g1 = gap[1] + 0.5;   // khe idler (kem long den)
    difference() {
        union() {
            span(FI_X_L, FI_Y, [g1, TB]);                            // khoi tren
            span(FI_TAB_X, [0.5, FI_Y[0] + EPS], [g1, TB]);          // tai bat vit
            span([FI_X_L[0], 14], FI_Y, [g0 - 4, g1 + EPS]);         // vach ngoai
            span([46, FI_X_L[1]], FI_Y, [g0 - 4, g1 + EPS]);         // vach trong
            span(FI_X_L, FI_Y, [g0 - 4, g0]);                        // tam duoi
        }
        // truc idler: M3 tu duoi len, oc cay nong ep vao mat duoi khoi tren
        zhole(idl, M3, g0 - 5, g0 + 1);
        zhole(idl, M3_INSERT, g1 - 1, g1 + 6);
        for (b = FI_BOLTS) {
            zslot(b, MF, FI_TRAVEL, [0, -1], TB - 7, TB + 1);
            zslot(b, MF_HEAD + 0.5, FI_TRAVEL, [0, -1], g1 - 1, TB - 6);
        }
        if (TB - 5 - (g1 + 8) > 4) span([16, 42], [FI_Y[0] + 6, FI_Y[1] + 1], [g1 + 8, TB - 5]);   // khoet nhe, mo ra sau
    }
}

module front_idler(side = "L") {
    if (side == "L") front_idler_left(GB_ABS);
    else translate([FRAME_W, 0, 0]) mirror([1, 0, 0]) front_idler_left(GA_ABS);
}

// ---------- Khoi goc sau: dong co XY o goc sau, trong khung, duoi dam tren ----------
// Vach sau ap vao mat truoc tru sau va dam sau tren (3 vit M5 ngang). Tam do dong co va nap vuon ra truoc,
// noi bang 2 tru phia truoc. Dong co treo duoi tam, than thong xuong. Idler goc kep giua tam va nap
// bang vit M3 dai + ong dem kim loai. Mat truoc + mat trong de ho cho curoa di ra.
// [dong co, idler, khoang X, tru ngoai X, tru trong X, mep ngoai X, cot dam canh X, x vit vao dam sau]
function mm_cfg(side) = side == "L"
    ? [MOTOR_B, IDL_BL_A, CB_X_L, [FX[0], 7], [64, CB_X_L[1]], FX[0], [FX[0], FX[0] + E], 74]
    : [MOTOR_A, IDL_BR_B, CB_X_R, [FX[1] - 7, FX[1]], [CB_X_R[0], FX[1] - 64], FX[1], [FX[1] - E, FX[1]], FRAME_W - 74];
MM_POST_Y = [CB_Y[0], CB_Y[0] + 7];      // 2 tru phia truoc
MM_REAR_Y = [Y_BACK_B + 3.5, CB_Y[1]];   // vach sau: sau soi B + bich puly
MM_POST_BOLT_Z = [TOP - 68, TOP - 40];             // 2 vit M6 vao ranh mat truoc tru sau

// 4 lo vit dong co, bo lo sat idler goc (dau vit trung ong dem) -> 3 vit
function motor_screws(m, idl) = [for (sx = [-1, 1], sy = [-1, 1]) let(p = [m[0], m[1]] + [sx, sy] * 15.5)
                                 if (norm(p - idl) > 10) p];

module motor_mount(side = "L") chamfer_env(mm_cfg(side)[2], CB_Y, [MOTOR_PLATE[0], TOP], 3) motor_mount_raw(side);
module motor_mount_raw(side = "L") {
    c = mm_cfg(side);
    m = c[0]; idl = c[1]; cx = c[2]; ox = c[3]; ix = c[4]; edge = c[5]; col = c[6]; bx = c[7];
    s = side == "L" ? 1 : -1;                 // huong vao trong may
    pt = MOTOR_PLATE[1];
    inner_x0 = s > 0 ? col[1] : col[0];       // mep trong cot dam canh
    difference() {
        union() {
            span(cx, CB_Y, MOTOR_PLATE);                              // tam do dong co
            span(cx, CB_Y, CAP_Z);                                    // nap
            span(ox, MM_POST_Y, [pt - EPS, CAP_Z[0] + EPS]);          // tru ngoai-truoc
            span(ix, MM_POST_Y, [pt - EPS, CAP_Z[0] + EPS]);          // tru trong-truoc
            span(cx, MM_REAR_Y, [MOTOR_PLATE[0], TB]);                // vach sau (duoi dam canh)
            hull() {                                                  // vach sau phan tren, ap dam sau; vat 45 do de in
                span(s > 0 ? [inner_x0, cx[1]] : [cx[0], inner_x0], MM_REAR_Y, [TB - EPS, TB]);
                span(s > 0 ? [inner_x0 + E, cx[1]] : [cx[0], inner_x0 - E], MM_REAR_Y, [TOP - EPS, TOP]);
            }
        }
        // dong co: lo bac + puly, 3 vit M3 tu tren xuong; lo dua luc giac qua nap; sat mep ngoai thi xe ranh ra ngoai
        zhole(m, 23, MOTOR_PLATE[0] - 1, pt + 1);
        for (p = motor_screws(m, idl)) {
            zhole(p, M3, MOTOR_PLATE[0] - 1, pt + 1);
            zhole(p, 6.5, pt, CAP_Z[1] + 1);
            if (abs(p[0] - edge) < 8) {
                zhole(p, 6.5, pt, TB + 1);
                span(s > 0 ? [edge - 1, p[0]] : [p[0], edge + 1], [p[1] - 3.25, p[1] + 3.25], [pt, TB + 1]);
            }
        }
        // idler goc: vit M3 tu nap xuong, oc cay nong ep tu tren vao tam
        zhole(idl, M3, pt - 1, CAP_Z[1] + 1);
        zhole(idl, M3_INSERT, pt - 6, pt + 1);
        // 2 oc cay nong M3 tu duoi cho nap che dong co (trim.scad)
        for (p = xy_cover_holes(m)) zhole(p, M3_INSERT, MOTOR_PLATE[0] - 1, MOTOR_PLATE[0] + 4.5);
        // vit M6 ngang + con truot: 2 vao ranh mat truoc tru sau, 1 vao ranh mat truoc dam sau tren
        for (b = concat([for (z = MM_POST_BOLT_Z) [(col[0] + col[1]) / 2, z]], [[bx, TOP - E / 2]])) {
            yhole(b, MF, MM_REAR_Y[0] - 1, MM_REAR_Y[1] + 1);
            yhole(b, MF_HEAD + 1, MM_REAR_Y[0] - 1, MM_REAR_Y[1] - 6);
        }
        // nhuong cho kep ti Y sau (rod_parts.scad)
        span(s > 0 ? [inner_x0 - 1, E + 37.5] : [FX[1] - E - 37.5, inner_x0 + 1], [YR_Y[1] - YC_W - 1.5, CB_Y[1] + 1], [YR_Z - 14.5, TOP + 1]);
        // chu CUBION khac chim tren nap
        translate([side == "L" ? 66 : FRAME_W - 66, (CB_Y[0] + CB_Y[1]) / 2, CAP_Z[1] - 0.6]) rotate([0, 0, side == "L" ? 90 : -90])
            linear_extrude(1) text("CUBION XL", size = 6, halign = "center", valign = "center",
                                   font = "Liberation Sans:style=Bold");
    }
}

module corner_print(part = PART, side = SIDE) {
    // idler truoc: up nguoc (mat tren ap dam xuong ban), tam duoi in bac cau giua 2 vach
    if (part == "front_idler")
        rotate([180, 0, 0]) translate([side == "L" ? -FX[0] : -(FRAME_W - FI_X_L[1]), 0, -TB]) front_idler(side);
    // khoi goc: mat ngoai (x = 5 / 255) up xuong ban
    if (part == "motor_mount") {
        if (side == "L") translate([TOP - MOTOR_PLATE[0], 0, 0]) rotate([0, -90, 0]) translate([-FX[0], -CB_Y[0], -MOTOR_PLATE[0]]) motor_mount("L");
        else rotate([0, 90, 0]) translate([-FX[1], -CB_Y[0], -MOTOR_PLATE[0]]) motor_mount("R");
    }
}

corner_print();
