// Tool (4 cai giong nhau): tam tool + Orbiter 2.0 + V6 + quat 3010 + board CAN EBB36. In PETG.
// Goc local = goc khop cua xe X: y = 0 o mat khop (bi thep), tam tool nam sau mat khop KM_GAP mm.
// Mat truoc tam tool co 3 cap chot thep 3 x 10 (khop Maxwell) nhan 3 bi cua xe X; o giua la lo khoa
// hinh chia khoa + 2 doc ep: chot ngang cua truc khoa xoay 90 do leo len doc, ep tam tool vao 3 bi.
// Gom: tool_plate (tam + nua ngam V6 co dinh + 2 tai bat Orbiter), v6_clamp, tool_cowl (op xanh la, quat 3010, so tool).
// Kich thuoc linh kien lay tu mo hinh that (cad/stock): Orbiter bat 2 vit M3 tu duoi len, cach nhau 37 mm,
// thang hang voi duong soi theo x.
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "tool_plate";
NUM  = 1;                                  // so tool khac tren op (1..4)

AX   = [0, T_AX_Y];
G_Z  = [V6_TOP_Z - 12.7, V6_TOP_Z];       // vung ngam ranh V6
KEY_Y = TP_Y[0] + 3;                       // mat truoc khoang xoay chot
RAMP_H = (LOCK_PIN_Y - 1.5) - KEY_Y + 0.3; // doc cao 1.56: ep truoc 0.3 mm
MB_X  = [-24, 24];                         // khoi ngam co dinh (rong ra 2 ben lam tai bat Orbiter)
CLP_X = [-13.5, 13.5];                         // ma kep V6 (giua 2 tai)
HORN_Y = AX[1] + 5.5;                      // 2 tai bat Orbiter nho ra sau mat phan khuon
ORB_SCREWS = [for (p = ORB_MOUNT) AX + p]; // 2 vit M3 x 12 tu duoi len vao vo Orbiter
ORB_CB_Z = V6_TOP_Z - 5.5;                 // mat tua dau vit (vit 12 an 6.5 vao vo Orbiter)
CLAMP_BX = 9;                              // 2 vit kep V6 o ngang co V6 (d 12)
// Op tool: hop vat goc om tan nhiet V6, mat truoc phang voi mat tam tool; quat 3010 o mat sau thoi ve truoc
CW_X  = [-17.5, 17.5];
CW_Y  = [TP_Y[0], AX[1] + 25];             // [3.74, 57]
CW_Z0 = V6_TOP_Z - 42.5;                   // -58.5: day op (dang ngang day tan nhiet)
CW_TOP = [TP_Z[0] - 0.3, G_Z[0] - 0.5, V6_TOP_Z - 4];   // dinh 3 doan: duoi tam tool / duoi ngam / sau ngam
CW_YS = [TP_Y[1] + 0.3, AX[1] + 12.3];     // 2 bac doi do cao
CW_W  = 2;
FAN_Y = CW_Y[1] - 10.5;                    // mat truoc quat 3010 (nam trong hoc sau)
FAN_ZC = -42;
CW_SCREWS = [[-15, 25], [15, 25]];         // 2 vit M3 tu duoi len oc cay trong day ngam V6

// Cap chot thep cho moi bi: 2 chot song song huong tam, cach nhau 5 mm, nam nua chim tren mat truoc
module km_pins(d = 3, extra = 0) {
    for (p = KM_PTS) {
        r = p / norm(p); t = [-r[1], r[0]];
        for (s = [-1, 1]) let(c = p + s * 2.5 * t)
            translate([c[0], TP_Y[0], c[1]]) rotate([0, atan2(r[0], r[1]), 0])
                cylinder(d = d, h = 10 + extra, center = true, $fn = 16);
    }
}

// Doc ep: 2 manh vanh khan tren mat truoc khoang xoay, cao dan tu goc 80 do (gan khe) ve 12 do (vi tri khoa)
function ramp_h(a) = a <= 12 ? RAMP_H : a >= 80 ? 0 : RAMP_H * (80 - a) / 68;
module ramps() {
    N = 18;
    for (base = [0, 180], k = [0 : N - 1]) {
        a0 = 90 * k / N; a1 = 90 * (k + 1) / N; h = ramp_h((a0 + a1) / 2);
        if (h > 0.01) translate([0, KEY_Y - EPS, 0]) rotate([-90, 0, 0]) linear_extrude(h + EPS)
            polygon([for (a = [a0, a1]) [3.6 * cos(base + a), -3.6 * sin(base + a)],
                     for (a = [a1, a0]) [12 * cos(base + a), -12 * sin(base + a)]]);
    }
}

module v6_groove_cut() {
    translate([AX[0], AX[1], 0]) {
        translate([0, 0, V6_TOP_Z - 3.7]) cylinder(d = 16.3, h = 3.8);
        translate([0, 0, V6_TOP_Z - 9.7]) cylinder(d = 12.2, h = 6.1);
        translate([0, 0, V6_TOP_Z - 12.8]) cylinder(d = 16.3, h = 3.2);
    }
}
module clamp_bolts(d, y0, y1) for (sx = [-1, 1]) yhole([sx * CLAMP_BX, (G_Z[0] + G_Z[1]) / 2], d, y0, y1);

module tool_plate() chamfer_env(TP_X, [TP_Y[0], HORN_Y], TP_Z, 2) tool_plate_raw();
module tool_plate_raw() {
    difference() {
        union() {
            span(TP_X, TP_Y, TP_Z);
            span(MB_X, [TP_Y[1] - EPS, AX[1]], G_Z);                          // nua ngam V6 co dinh
            for (x = [[MB_X[0], CLP_X[0] - 0.3], [CLP_X[1] + 0.3, MB_X[1]]])   // 2 tai bat Orbiter
                chamfer_env(x, [AX[1] - 1, HORN_Y], G_Z, 1.5) span(x, [AX[1] - 1, HORN_Y], G_Z);
            for (x = [[MB_X[0], MB_X[0] + 4], [MB_X[1] - 4, MB_X[1]]]) hull() {   // 2 gan do ngam
                span(x, [TP_Y[1] - EPS, TP_Y[1]], [G_Z[0] - 12, G_Z[1]]);
                span(x, [TP_Y[1] - EPS, AX[1] - 12], [G_Z[0] - EPS, G_Z[0]]);
            }
        }
        km_pins(3.05, 0.4);
        // lo chia khoa (chot doc di qua) + khoang xoay chot phia sau
        yhole([0, 0], 6.6, TP_Y[0] - 1, KEY_Y + EPS);
        span([-1.9, 1.9], [TP_Y[0] - 1, KEY_Y + EPS], [-11, 11]);
        yhole([0, 0], 25, KEY_Y, TP_Y[1] + 1);
        // 2 lo chot dock (vat mieng phia sau de tu dinh tam)
        for (p = DOCK_PIN) {
            yhole(p, 4.2, TP_Y[0] - 1, TP_Y[1] + 1);
            translate([p[0], TP_Y[1] - 1.5, p[1]]) rotate([-90, 0, 0]) cylinder(d1 = 4.2, d2 = 7.2, h = 1.51);
        }
        // 2 hoc giam khoi luong o mat sau (tren ngam V6, chua 4 mm mat truoc)
        for (sx = [-1, 1]) span(sx > 0 ? [14, 23.5] : [-23.5, -14], [TP_Y[0] + 4, TP_Y[1] + 1], [G_Z[1] + 2, 30]);
        v6_groove_cut();
        // kep V6: 2 vit M3 x 30, dai oc trong khe mo tu duoi
        clamp_bolts(M3, TP_Y[1] - 1, AX[1] + 1);
        for (sx = [-1, 1]) span([sx * CLAMP_BX - 3.4, sx * CLAMP_BX + 3.4], [20, 22.9], [G_Z[0] - 1, (G_Z[0] + G_Z[1]) / 2 + 3.4]);
        // Orbiter: 2 vit M3 x 12 tu duoi len, dau vit chim trong tai
        for (p = ORB_SCREWS) {
            zhole(p, M3, G_Z[0] - 1, G_Z[1] + 1);
            zhole(p, M3_HEAD + 0.4, G_Z[0] - 1, ORB_CB_Z);
        }
        // oc cay nong cho vit op tool
        for (p = CW_SCREWS) zhole(p, M3_INSERT, G_Z[0] - 1, G_Z[0] + 5);
    }
    ramps();
}

module v6_clamp() chamfer_env(CLP_X, [AX[1], AX[1] + 12], G_Z, 1.5) v6_clamp_raw();
module v6_clamp_raw() {
    difference() {
        span(CLP_X, [AX[1], AX[1] + 12], G_Z);
        v6_groove_cut();
        clamp_bolts(M3, AX[1] - 1, AX[1] + 13);
        clamp_bolts(M3_HEAD + 0.3, AX[1] + 9, AX[1] + 13);
    }
}

// ---------- Op tool (xanh la): hop vat goc kieu Rat Rig, 3 doan cao dan ve sau ----------
module cowl_env(o = 0) {
    ys = [CW_Y[0], CW_YS[0], CW_YS[1], CW_Y[1]];
    for (i = [0 : 2]) let(y = [ys[i] - (i > 0 ? 3 : 0) + o, ys[i + 1] - o])
        cbox([CW_X[0] + o, CW_X[1] - o], y, [CW_Z0 + o, CW_TOP[i] - o], 3);
}
module tool_cowl(n = NUM) {
    difference() {
        union() {
            cowl_env();
            for (p = CW_SCREWS) intersection() { zhole(p, 8, CW_Z0, CW_TOP[1]); span(CW_X, CW_Y, [CW_Z0, CW_TOP[1]]); }
        }
        // Lui bac cao 0.3 mm khoi canh duoi va mat sau tam tool
        span(TP_X,[CW_Y[0]-1,CW_YS[0]],[CW_TOP[0],TP_Z[1]]);        // khoang trong: om tan nhiet, ho phia tren (ngam V6 va tam tool che)
        difference() {
            union() {
                span([CW_X[0] + CW_W, CW_X[1] - CW_W], [CW_Y[0] + CW_W, FAN_Y - CW_W], [CW_Z0 + CW_W, 10]);
            }
            for (p = CW_SCREWS) zhole(p, 8, CW_Z0 - 1, CW_TOP[1] + 1);
        }
        // lo day cho co tan nhiet / ong nhiet
        translate([AX[0], AX[1], CW_Z0 - 1]) cylinder(d = 23.5, h = CW_W + 2);
        // hoc quat 3010 o mat sau + lo gio + 4 lo moi vit tu ren
        span([-15.3, 15.3], [FAN_Y, CW_Y[1] + 1], [FAN_ZC - 15.3, FAN_ZC + 15.3]);
        yhole([0, FAN_ZC], 28, FAN_Y - CW_W - 1, FAN_Y + 1);
        for (sx = [-1, 1], sz = [-1, 1]) yhole([sx * 12, FAN_ZC + sz * 12], 2.2, FAN_Y - 6, FAN_Y + 1);
        // khe thoat gio 2 ben (ngang canh tan nhiet)
        for (sx = [-1, 1], z = [-52, -45, -38]) span(sx > 0 ? [CW_X[1] - CW_W - 1, CW_X[1] + 1] : [CW_X[0] - 1, CW_X[0] + CW_W + 1],
                                                       [AX[1] - 9, AX[1] + 9], [z - 2, z + 2]);
        // 2 vit M3 tu duoi len, dau vit chim
        for (p = CW_SCREWS) { zhole(p, M3, CW_Z0 - 1, CW_TOP[1] + 1); zhole(p, M3_HEAD + 0.4, CW_Z0 - 1, CW_TOP[1] - 6); }
        // so tool khac chim tren mat truoc
        translate([0, CW_Y[0] - EPS, (CW_Z0 + CW_TOP[0]) / 2]) rotate([90, 0, 0]) mirror([0, 0, 1])
            linear_extrude(0.8 + EPS) {
                text(str(n), size = 11, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
                // Cap vach nghieng dong bo voi luoi hut xe X
                for (sx = [-1, 1]) scale([sx, 1]) polygon([[7, -5], [9, -5], [12, 5], [10, 5]]);
            }
    }
}

// Tool day du kem linh kien; n = so tool (1..4)
module tool_printed(n = 1) { tool_plate(); v6_clamp(); tool_cowl(n); }
module tool_vitamins() {
    translate([AX[0], AX[1], V6_TOP_Z]) e3d_v6();
    translate([AX[0], AX[1], V6_TOP_Z]) orbiter2();
    translate([0, FAN_Y, FAN_ZC]) rotate([0, 0, 90]) fan3010_x();
}
module tool_core(pc) {
    color(pc) { tool_plate(); v6_clamp(); }

    color(C_STEEL) km_pins(3);
    tool_vitamins();
}

module tool_full(pc, ac, n = 1) {
    tool_core(pc);
    color(ac) tool_cowl(n);
}

module tool_print(part = PART, n = NUM) {
    if (part == "tool_plate") translate([0, 0, -TP_Y[0]]) rotate([90, 0, 0]) tool_plate();             // mat khop up xuong ban
    if (part == "v6_clamp")   translate([0, 0, AX[1] + 12]) rotate([-90, 0, 0]) v6_clamp();
    if (part == "cowl")       translate([0, 0, -CW_Y[0]]) rotate([90, 0, 0]) tool_cowl(n);           // mat truoc (co so) up xuong ban
}

tool_print();
