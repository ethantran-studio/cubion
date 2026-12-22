// Xe X (carriage) cua may doi tool. In PETG.
// Goc local "khop": x = tam xe, y = 0 o mat khop (huong +y ra sau, ve phia tool), z = 0 o tam khoa (ZC).
// v2: xe treo tren 2 ti X phi 10 qua 2 vong bi LM10LUU. Noi vong bi ho phia duoi, giu bang 2 day rut moi o
// (trong luong xe ep noi xuong vong bi). Thao: go mat na, nha curoa, cat day rut, nhac xe len 10 mm roi lui ra sau.
// Tren mat khop: 3 bi thep 6 mm (khop dong hoc Maxwell) + truc khoa xoay bang servo DS3218.
// Gom: x_carriage (tam xe), lock_hub (noi servo - truc khoa), part_duct (ong gio quat 5015 chung).
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "x_carriage";

PL_Y   = [-10, 0];
PL_Z   = [-64, 72];

CL_Y   = [-22, 0];                             // khoi kep curoa
CL_Z   = [44, 72];
TH_HALF = 24;                                  // curoa X ket thuc o xc +- 24
BELT_Y = BELT_DY - YC_OFF;                     // -14
BELT_Z = [Z_BA - ZC, Z_BB - ZC];               // 52, 66
BRG    = [13, 15.5, 1];                        // vong bi F686: OD, OD bich, day bich
// Servo DS3218 (kich thuoc theo mo hinh that): mat tren than o y = SV_TOP, truc ra huong +y dong tam truc khoa,
// dinh horn tron o SV_TOP + 10.5; tai bat y [SV_TOP - 8.8, SV_TOP - 5.6], 4 lo cach 49.5 x 10
SV_TOP = -25.5;
SV_TAB_Y = [SV_TOP - 8.8, SV_TOP - 5.6];
SV_HOLES = [for (x = [-35.2, 14.3], z = [-5, 5]) [x, z]];
HUB_Y  = [SV_TOP + 10.5, -11];
// Cam bien LJ12A3: ong ren 12 mm, dau do cao hon dau phun 2 mm

PRB_TAB_Z = [-32, -26];
// Quat sen 5015 (than y [-25, -10], mat hut quay ra truoc), tam truc o z = BL_ZC, mieng thoi x [7.5, 27.5] huong xuong
BL_Y   = [-25, -10];
BL_ZC  = -38;
BL_HOLES = [[23, BL_ZC + 20], [-20, BL_ZC - 18]];     // 2 tai cheo goc (theo mo hinh that)
IN_X = [7.5, 27.5];
IN_Z = BL_ZC - 25.4;                            // -63.4: mieng quat
// Ong gio 2 nhanh: hop chia gio nam duoi tam xe, 2 nhanh om 2 ben khoi nhiet, mieng thoi nghieng vao dau bec
DW   = 1.6;
DC_Z = [NOZZLE_DZ + 3.6, PL_Z[0] - 0.6 - DW];   // long ong [-74.7, -66.2]: day ngoai cao hon bec 2 mm, nap duoi day tam xe
DC_X = [-21, IN_X[1]];                          // hop chia gio
DC_Y = [BL_Y[0], 12];
ARM_X = [14.6, 19.4];                           // long 2 nhanh (doi xung qua x = 0)
ARM_Y = [DC_Y[1] - 1, T_AX_Y + 7];
JET_Y = [T_AX_Y - 6, T_AX_Y + 6];               // mieng thoi 2 ben bec
JET_A = 22;                                     // goc chuc xuong cua mieng thoi
DC_SCREWS = [[-16, -5], [22, -5]];              // 2 vit M3 x 16 tu duoi len, ren vao day tam xe
DC_POSTS  = [[-10, -16], [-1, -16], [-10, 3], [-1, 3], [12, 3]];   // cot d3 do nap hop chia gio khi in

// Cong tac X (home X max): nam tren mep phai tam xe, mat tren huong +x, gat vao tam dau khop XY phai.
// Giu bang tai chu U: tam truoc (vit M2 tu ren) + 2 vach 2 dau (in dung tu mat khop, tam truoc in bac cau).
XSW_Y  = (PL_Y[0] + PL_Y[1]) / 2;               // -5: tam be day cong tac
XSW_ZC = 27;                                    // trong vung tam dau khop XY (z local 12..42)
XSW_Z  = [XSW_ZC - SW_L / 2 - 0.2, XSW_ZC + SW_L / 2 + 0.2];
module x_switch_tf() translate([CAR_HW, XSW_Y, XSW_ZC]) rotate([0, 90, 0]) children();
module x_switch_ear() difference() {
    union() {
        span([XC_HX - 1, CAR_HW + 8], [-13, XSW_Y - SW_W / 2], [XSW_Z[0] - 2, XSW_Z[1] + 2]);   // tam truoc
        for (z = [[XSW_Z[0] - 2, XSW_Z[0]], [XSW_Z[1], XSW_Z[1] + 2]])
            span([CAR_HW - 2, CAR_HW + 8], [XSW_Y - SW_W / 2 - EPS, PL_Y[1]], z);                  // 2 vach
    }
    x_switch_tf() for (h = SW_HOLES) translate([h[0], 0, h[1]]) rotate([90, 0, 0]) cylinder(d = 1.8, h = 30, center = true, $fn = 16);
}

// Noi vong bi X: hop tu tam ti len XC_TOP, lo LM10LUU, 2 go chan dau
XC_TOP = 48;                                   // duoi day curoa A (49) 1 mm
XC_HX  = LM10L[2] / 2 + 2;                     // 29.5
XC_TIE = [-16, 16];                            // 2 day rut 3.6 mm moi o
module x_cradles() {
    for (r = XR) span([-XC_HX, XC_HX], [r[0] - XBR_R, r[0] + XBR_R], [r[1], XC_TOP]);
    span([-XC_HX, XC_HX], [XR[0][0], PL_Y[1]], [XC_TOP - 6, XC_TOP]);   // tam noi 2 noi voi tam xe
}
module x_cradle_cuts() for (r = XR) {
    xhole(r, LM10L[1] + 0.2, -LM10L[2] / 2 - 0.1, LM10L[2] / 2 + 0.1);
    xhole(r, LM10L[0] + 4, -XC_HX - 1, XC_HX + 1);
    span([-XC_HX - 1, XC_HX + 1], [r[0] - XBR_R - 1, r[0] + XBR_R + 1], [r[1] - 12, r[1]]);   // ho phia duoi
    // day rut: 2 khe dung 2 ben o + ranh vat qua dinh (o truoc) hoac duong ham duoi khoi kep curoa (o sau)
    ry = LM10L[1] / 2 + 0.95;
    top = r[1] + LM10L[1] / 2 + 0.3;
    for (x = XC_TIE) {
        for (s = [-1, 1]) span([x - 1.8, x + 1.8], [r[0] + s * ry - 0.9, r[0] + s * ry + 0.9], [r[1] - 1, top + 1.8]);
        span([x - 1.8, x + 1.8], [r[0] - ry - 0.9, r[0] + ry + 0.9], [top, top + 1.8]);
    }
}
module x_carriage() {
    chamfer_env([PRB[0] - 8, CAR_HW], [XR[0][0] - XBR_R, PL_Y[1]], PL_Z, 2) x_carriage_raw();
    x_switch_ear();
}
module x_carriage_raw() {
    difference() {
        union() {
            span([-CAR_HW, CAR_HW], PL_Y, PL_Z);                                   // tam xe
            x_cradles();
            span([-TH_HALF, TH_HALF], CL_Y, CL_Z);                                 // khoi kep curoa
            for (x = [[-39, -31], [11, 19]]) span(x, [SV_TAB_Y[1], PL_Y[0] + EPS], [-10, 10]);   // 2 de bat servo
            span([-39,-CAR_HW+1], PL_Y, [-10,10]);   // chan de trai tua het be rong len tam xe
            hull() {                                                               // tai cam bien + gan
                span([PRB[0] - 8, -25], [PRB[1] - 7, PL_Y[0] + EPS], PRB_TAB_Z);                 // dung ngoai than quat 5015 (x > -23.8)
                span([-CAR_HW, -CAR_HW + EPS], [PRB[1] - 7, PL_Y[0] + EPS], [PRB_TAB_Z[0] - 12, PRB_TAB_Z[1]]);
            }
            span([PRB[0] - 8, -CAR_HW + EPS], [PRB[1] - 7, PL_Y[0] + EPS], PRB_TAB_Z);
        }
        // 3 hoc bi thep 6 mm (dan keo): tam bi nam tren mat khop
        for (p = KM_PTS) {
            translate([p[0], 0, p[1]]) sphere(d = KM_BALL + 0.1, $fn = 32);
            yhole(p, KM_BALL + 0.1, -3, 1);
        }
        // truc khoa: 2 vong bi F686 lien nhau trong lo 13, bich o 2 mat
        yhole([0, 0], BRG[0], PL_Y[0] - 1, PL_Y[1] + 1);
        yhole([0, 0], BRG[1], PL_Y[1] - BRG[2], PL_Y[1] + 1);
        yhole([0, 0], BRG[1], PL_Y[0] - 1, PL_Y[0] + BRG[2]);
        x_cradle_cuts();
        // ranh kep curoa: 2 tang (A duoi, B tren), vao tu 2 ben, co rang GT2
        for (bz = BELT_Z, s = [-1, 1]) {
            translate([s > 0 ? 5 : -TH_HALF - 1, BELT_Y - 1, bz - 3.6]) cube([TH_HALF - 4, 2, 7.2]);
            for (i = [0 : 8]) translate([s * (6 + i * 2) - 0.5, BELT_Y - 1.7, bz - 3.6]) cube([1, 0.8, 7.2]);
        }
        // Chua gan giua tai phai va khoang quay moay-o
        span([10,17.5], [SV_TAB_Y[1]-1,SV_TOP-3], [-1.3,1.3]);
        yhole([0,0],25,HUB_Y[0]-0.5,PL_Y[0]-0.1);
        // servo: 4 vit tu taro vao 2 de
        for (p = SV_HOLES) yhole(p, 2.6, SV_TAB_Y[1] - 1, PL_Y[0] + 4);
        // 2 lo moi ngang cho vit bat mat na xe X (trim.scad) vao mat ngoai 2 de servo
        xhole([CV_BOLT_Y, 0], 2.6, -40, -33);
        xhole([CV_BOLT_Y, 0], 2.6, 13, 20);
        // ong gio: 2 lo moi vit M3 tu taro o day tam
        for (p = DC_SCREWS) zhole(p, 2.6, PL_Z[0] - 1, PL_Z[0] + 12);
        // quat 5015: 2 vit tu taro
        for (p = BL_HOLES) yhole(p, 2.6, PL_Y[0] - 1, PL_Y[0] + 7);
        // cam bien: lo ren 12, kep bang 2 dai oc
        zhole(PRB, 12.5, PRB_TAB_Z[0] - 20, PRB_TAB_Z[1] + 1);
        // cua so giam khoi luong giua tam (ben duoi khoa, sau quat)
        hull() for (x = [-11,11], z = [-55,-43]) yhole([x,z],6,PL_Y[0]-1,PL_Y[1]+1);
        // Thu vai tam xe ve be rong khoi kep, giu nguyen ranh GT2
        for (s = [-1,1]) scale([s,1,1]) translate([0,1,0]) rotate([90,0,0])
            linear_extrude(2-PL_Y[0]) polygon([[TH_HALF,PL_Z[1]+1],[CAR_HW+1,PL_Z[1]+1],
                [CAR_HW+1,CL_Z[0]-1],[TH_HALF,CL_Z[0]+8]]);
        // Hai ranh vat nong o mat truoc, khong cat toi day dai
        for (s = [-1,1], i = [0:2]) scale([s,1,1])
            translate([6+5*i,CL_Y[0]+0.8,CL_Z[0]+9]) rotate([90,0,0])
                linear_extrude(1) polygon([[0,0],[2.5,0],[6.5,12],[4,12]]);
        // chu XL khac chim tren mat truoc khoi kep curoa
        translate([0, CL_Y[0] + 0.6, (CL_Z[0] + BELT_Z[0] - 3.6) / 2]) rotate([90, 0, 0])
            linear_extrude(1) text("XL", size = 4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// Dia noi: bat vao horn tron nhom cua servo (2 vit M3), om truc khoa 6 mm bang vit M3 hong
module lock_hub() {
    difference() {
        yhole([0, 0], 24, HUB_Y[0], HUB_Y[1]);
        yhole([0, 0], 6.05, HUB_Y[0] - 1, HUB_Y[1] + 1);
        for (sx = [-1, 1]) yhole([sx * 8, 0], M3, HUB_Y[0] - 1, HUB_Y[1] + 1);
        // Vit tri M3 x 8 tu duoi, taro truc tiep. Dau vit nam gon trong duong kinh quay.
        zhole([0,(HUB_Y[0]+HUB_Y[1])/2],2.6,-13,0);
        // Hai vit dau con 90 do, khong de dau vit can vong bi
        for (s=[-1,1]) translate([s*8,HUB_Y[1]+EPS,0]) rotate([90,0,0])
            cylinder(d1=6.4,d2=M3,h=1.5+EPS);
    }
}

// Truc khoa (thep 6 mm) + chot ngang 3 x 20; ang = 0: chot doc (mo), 90: chot ngang (khoa)
module lock_shaft(ang = 90) {
    color(C_STEEL) {
        yhole([0, 0], 6, HUB_Y[0], LOCK_PIN_Y + 2.5);
        translate([0, LOCK_PIN_Y, 0]) rotate([0, ang, 0]) cylinder(d = 3, h = 20, center = true);
    }
}

// Ong gio 2 nhanh: co chup mieng quat 5015 -> hop chia gio duoi tam xe -> 2 nhanh chay ra sau om 2 ben khoi nhiet,
// mieng thoi o mat trong 2 nhanh chuc xuong JET_A do vao dau bec (kieu ong gio Rat Rig / Stealthburner)
module duct_channel(o) {
    span([DC_X[0] - o, DC_X[1] + o], [DC_Y[0] - o, DC_Y[1] + o], [DC_Z[0] - o, DC_Z[1] + o]);
    for (sx = [-1, 1]) span(sx > 0 ? [ARM_X[0] - o, ARM_X[1] + o] : [-ARM_X[1] - o, -ARM_X[0] + o],
                            [ARM_Y[0] - o, ARM_Y[1] + o], [DC_Z[0] - o, DC_Z[1] + o]);
}
module part_duct() {
    difference() {
        union() {
            duct_channel(DW);
            span([IN_X[0] - DW, IN_X[1] + DW], [BL_Y[0] - DW, BL_Y[1]], [DC_Z[1], IN_Z + 1]);   // co chup 3 mat (mat thu 4 la tam xe)
        }
        difference() {
            duct_channel(0);
            for (p = DC_SCREWS) zhole(p, 7, DC_Z[0] - 1, DC_Z[1] + 1);
            for (p = DC_POSTS) zhole(p, 3, DC_Z[0] - 1, DC_Z[1] + 1);
        }
        for (p = DC_SCREWS) { zhole(p, M3, DC_Z[0] - DW - 1, DC_Z[1] + DW + 1); zhole(p, M3_HEAD + 0.4, DC_Z[0] - DW - 1, DC_Z[0] + 3); }
        span(IN_X, [BL_Y[0], BL_Y[1] + 1], [DC_Z[1] - 1, IN_Z + 6]);
        // mieng thoi: khe tren mat trong moi nhanh, nghieng xuong
        for (sx = [-1, 1]) translate([sx * ARM_X[0], 0, DC_Z[0] + 2.2]) rotate([0, -sx * JET_A, 0])
            span([-3, 3], JET_Y, [-1.6, 1.6]);
    }
}

// Xe X kem linh kien (dung trong assembly); lock = goc chot khoa
module hub_sweep() {
    // Bao hinh quay, tru long truc
    difference() {
        yhole([0,0],24,HUB_Y[0],HUB_Y[1]);
        yhole([0,0],6.05,HUB_Y[0]-1,HUB_Y[1]+1);
    }
}
module carriage_bolts() {
    for (p=BL_HOLES) yhole(p,3,BL_Y[0],BL_Y[0]+20);
    xhole([CV_BOLT_Y,0],3,CV_X[0],CV_X[0]+8);
    xhole([CV_BOLT_Y,0],3,CV_X[1]-15,CV_X[1]-3);
}
module x_bearings() for (r = XR) translate([0, r[0], r[1]]) rotate([0, 90, 0]) lm_bearing(LM10L);
module carriage_printed() { x_carriage(); lock_hub(); part_duct(); }
module carriage_vitamins() {
    translate([0, SV_TOP, 0]) servo_ds3218();
    translate([0, BL_Y[0], BL_ZC]) blower5015();
    translate([PRB[0], PRB[1], NOZZLE_DZ + 2]) lj12_probe();
}
module carriage_full(pc, lock = 90) {
    color(pc) { x_carriage(); rotate([0,lock,0]) lock_hub(); part_duct(); }
    x_bearings();
    for (p = KM_PTS) color(C_STEEL) translate([p[0], 0, p[1]]) sphere(d = KM_BALL, $fn = 24);
    color(C_STEEL) for (s = [-1, 1]) yhole([0, 0], BRG[0], s > 0 ? -5 : -10, s > 0 ? 0 : -5);
    lock_shaft(lock);
    translate([0, SV_TOP, 0]) servo_ds3218();
    translate([0, BL_Y[0], BL_ZC]) blower5015();
    translate([PRB[0], PRB[1], NOZZLE_DZ + 2]) lj12_probe();
    x_switch_tf() microswitch();
}

module carriage_print(part = PART) {
    if (part == "x_carriage") rotate([-90, 0, 0]) x_carriage();                     // mat khop up xuong ban
    if (part == "lock_hub")   translate([0, 0, -HUB_Y[0]]) rotate([90, 0, 0]) lock_hub();
    if (part == "duct")       translate([0, 0, -(DC_Z[0] - DW)]) part_duct();                          // day ong up xuong ban
}

carriage_print();
