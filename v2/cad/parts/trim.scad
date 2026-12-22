// Op trang tri (cho ngoai hinh thuong mai, may van ho). In PETG.
//  - corner_cap      : op 8 goc khung, vo vat canh om 3 mat ngoai (tren) hoac 2 mat ben (duoi, che ca chan may)
//  - xy_motor_cover  : nap che dong co XY treo duoi khoi goc sau (3 mat + day, ho phia tru sau), khe gio
//  - carriage_cover  : mat na xe X che servo + quat 5015, luoi hut gio, chu CUBION khoet xuyen (kieu stencil)
//  - logo_diffuser   : tam khuech tan in PETG TRONG sau chu CUBION, giu 1 doan LED WS2812B 3 bong -> logo phat sang
//  - slot_strips()   : nep che ranh 3030 mua san (PVC xanh la) tren cac ranh ngoai khong bat gi
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "corner_cap_top";
SIDE = "L";

// ---------- Op goc ----------
// Local: goc khung o goc toa do, khung nam o x >= 0, y >= 0, z <= 0 (goc tren). Vo day CT, om dai CL moi mat.
CT = 3;  CL = 45;  CC = 2;
CC_BOLT = [CL - 8, -E / 2];                 // vit M6 vao ranh (x hoac y doc dam, z giua dam)
module corner_cap(top = true) {
    // op tren: co nap ngang day CT; op duoi (da lat z): khong nap, 2 vach keo qua mat dam 8 mm de che chan may
    zt = top ? CT : FZ[0] - 12;
    zb = -CL;
    difference() {
        cbox([-CT, CL], [-CT, CL], [zb, zt], CC);
        span([0, CL + 1], [0, CL + 1], [zb - 1, top ? 0 : zt + 1]);    // khung (+ chan)
        // vit M6 dau tron: 1 vao ranh mat ngoai dam canh (x = 0), 1 vao ranh mat truoc dam ngang (y = 0)
        xhole([CC_BOLT[0], CC_BOLT[1]], MF, -CT - 1, 1);
        xhole([CC_BOLT[0], CC_BOLT[1]], 11, -CT - 1, -1.5);
        yhole([CC_BOLT[0], CC_BOLT[1]], MF, -CT - 1, 1);
        yhole([CC_BOLT[0], CC_BOLT[1]], 11, -CT - 1, -1.5);
    }
}
// dat op vao goc (sx, sy = 0/1: trai/phai, truoc/sau), top = goc tren
module corner_cap_at(sx, sy, top) {
    p = [sx ? FX[1] : FX[0], sy ? FY[1] : FY[0], top ? TOP : FZ[0]];
    translate(p) mirror([sx, 0, 0]) mirror([0, sy, 0]) mirror([0, 0, top ? 0 : 1]) corner_cap(top);
}
module corner_caps() for (sx = [0, 1], sy = [0, 1], t = [0, 1]) corner_cap_at(sx, sy, t == 1);

// ---------- Nap che dong co XY ----------
MC_G = 1;  MC_W = 2;                                       // khe ho quanh than, day vach
MC_BOT = [MOTOR_FACE_Z - 48 - MC_G - MC_W, MOTOR_FACE_Z - 48 - MC_G];   // day nap, tren dam canh giua
function mc_m(side) = side == "L" ? MOTOR_B : MOTOR_A;
function mc_fl(side) = mc_m(side)[1] - NEMA_HALF - MC_G - MC_W - 10;   // mep truoc tai bat
function mc_holes(side) = xy_cover_holes(mc_m(side));
module xy_motor_cover(side = "L") {
    m = mc_m(side); h = NEMA_HALF + MC_G; o = h + MC_W;
    rear = FY[1] - E - 0.5;                                // ho phia sau, khong cham tru sau
    difference() {
        union() {
            cbox([m[0] - o, m[0] + o], [m[1] - o, rear], [MC_BOT[0], MOTOR_FACE_Z], 1.5);
            span([m[0] - 18, m[0] + 18], [mc_fl(side), m[1] - h], [MOTOR_FACE_Z - 3, MOTOR_FACE_Z]);   // tai bat len tam
        }
        span([m[0] - h, m[0] + h], [m[1] - h, rear + 1], [MC_BOT[1], MOTOR_FACE_Z + 1]);
        for (p = mc_holes(side)) { zhole(p, M3, MOTOR_FACE_Z - 4, MOTOR_FACE_Z + 1); }
        for (i = [-2 : 2]) span([m[0] - 14, m[0] + 14], [m[1] - o - 1, m[1] - h + 1], [MOTOR_FACE_Z - 26 + i * 6, MOTOR_FACE_Z - 23 + i * 6]);   // khe gio mat truoc
        for (i = [-2 : 2]) span([m[0] - 12 + i * 6, m[0] - 9 + i * 6], [m[1] - 14, m[1] + 14], [MC_BOT[0] - 1, MC_BOT[1] + 1]);       // khe gio day
    }
}

// ---------- Mat na xe X (toa do local xe X, xem carriage.scad) ----------
// Bien dang mat truoc va vach song song, vat mep tiep xuc ban in.
module cover_shell(inset = 0) {
    l = CV_X[0]; r = CV_X[1]; b = CV_Z[0]; t = CV_Z[1];
    module section(d, y) {
        translate([0, y, 0]) rotate([90, 0, 0]) linear_extrude(EPS)
            offset(delta = -d) polygon([[l, t-9], [l+9, t], [r-9, t], [r, t-9],
                [r, b+14], [r-14, b], [l+21, b], [l, b+21]]);
    }
    hull() {
        section(inset > 0 ? inset : 1.6, CV_Y[0] + inset + EPS);
        section(inset, CV_Y[0] + inset + 1.6);
        section(inset, CV_Y[1] + inset);
    }
}

// Mat den ap tu ngoai, hai tru dinh vi qua vo xanh, dung chung vit voi logo
module face_outline() {
    w = (CV_X[1]-CV_X[0])/2-4;
    t = CV_Z[1]-6; b = CV_Z[0]+5;
    translate([LG_XC,0]) offset(r=2) offset(delta=-2)
        polygon([[-w,t-7],[-w+7,t],[w-7,t],[w,t-7],[w,2],[w-4,-9],
                 [w-4,b+11],[w-15,b],[-w+15,b],[-w+4,b+11],[-w+4,-9],[-w,2]]);
}
module cover_intake() {
    for (p=CV_PEGS) yhole(p,3+2*CV_FACE_G,CV_Y[0]-1,CV_Y[0]+CV_W+1);
    // Cua nhan logo va tru dinh vi
    for (x=LG_SCREW_X) yhole([x,LG_ZC],5.2+2*CV_FACE_G,CV_Y[0]-1,CV_Y[0]+CV_W+1);
    span([LG_XC-LG_W/2-0.5,LG_XC+LG_W/2+0.5],[CV_Y[0]-1,CV_Y[0]+CV_W+1],[LG_ZC-6,LG_ZC+6]);
    yhole([LG_XC,CV_FAN_Z],2*(CV_GRILLE_R+0.35),CV_Y[0]-1,CV_Y[0]+CV_W+1);
}
module intake_grille() {
    y = CV_Y[0]-CV_FACE_T;
    difference() {
        union() {
            logo_tf() translate([0,0,-CV_FACE_T]) linear_extrude(CV_FACE_T) face_outline();
            // Chot dinh vi duoi, co the tan nong tu mat trong
            for (p=CV_PEGS) yhole(p,3,CV_Y[0]-EPS,CV_Y[0]+CV_W+2);
            for (x=LG_SCREW_X) yhole([x,LG_ZC],5.2,CV_Y[0]-EPS,CV_Y[0]+CV_W+LG_PAD);
        }
        for (x=LG_SCREW_X) yhole([x,LG_ZC],1.6,y+0.65,CV_Y[0]+CV_W+LG_PAD+1);
        logo_tf() translate([0,0,-CV_FACE_T-1]) linear_extrude(CV_FACE_T+2) logo_2d(0);
        // Trang luoi liem tren mu kabuto
        logo_tf() translate([LG_XC,LG_ZC+24,-CV_FACE_T-1]) linear_extrude(CV_FACE_T+2)
            difference() { circle(r=14,$fn=80); translate([0,6]) circle(r=15,$fn=80); }
        // Mat xech, de lo lop vo xanh
        logo_tf() translate([LG_XC,0,-CV_FACE_T-1]) linear_extrude(CV_FACE_T+2) {
            for (s=[-1,1]) scale([s,1]) {
                polygon([[5,-3],[26,5],[23,-2],[13,-6],[7,-5.5]]);
                // Mang gio hai ben mui
                polygon([[7,-9],[21,-6],[14,-14],[9,-16]]);
                polygon([[11,-18],[22,-12],[24,-19],[17,-22]]);
                polygon([[19,-25],[24,-22],[25,-39],[21,-36]]);
            }
            // Khe ngang uon theo ham
            for (i=[0:4]) let(w=[12,17,17,17,13][i], z=CV_FAN_Z+8-i*6)
                translate([0,z]) offset(r=0.65,$fn=12)
                    polygon([[-w,-2],[-5,0],[5,0],[w,-2],[w,-5.2],[5,-3.3],[-5,-3.3],[-w,-5.2]]);
        }
    }
}

// Giap menpo: mat lung phang de in va dan vao tam den
module menpo_relief() {
    module facet(base, crest, height) hull() {
        linear_extrude(0.9) polygon(base);
        translate([0,0,height-0.2]) linear_extrude(0.2) polygon(crest);
    }
    for (s=[-1,1]) scale([s,1,1]) {
        // Sung mu kabuto va chan may
        facet([[-1,0],[9,6],[26,10],[32,10],[28,6],[6,-2],[-1,-4]],
              [[1,0],[12,5],[29,9],[26,7],[8,0],[1,-2]],3.8);
        facet([[24,8],[28,15],[33,34],[35,34],[35,21],[32,7],[26,6]],
              [[27,9],[33,26],[32,14],[30,9]],4);
        // Go ma va nanh
        facet([[25,8],[32,9],[32,-4],[27,-14],[18,-21],[16,-18],[25,-6]],
              [[29,6],[30,2],[26,-9],[20,-16],[24,-8]],3.6);
        facet([[26,-11],[25,-21],[20,-28],[17,-38],[15.5,-38],[14,-29],[15,-21],[20,-15]],
              [[22,-17],[18,-28],[16,-32],[17,-22]],5);
        // Hai la giap ham va cam
        facet([[24,-16],[28,-14],[28,-32],[23,-45],[14,-53],[16,-45],[24,-32]],
              [[26,-20],[26,-32],[21,-43],[20,-42],[25,-31]],3.2);
        facet([[24,-41],[21,-50],[11,-57],[-1,-57],[-1,-54],[12,-52]],
              [[19,-48],[11,-55],[1,-55],[11,-54]],3);
    }
    // Song mui, hai canh mui va lo mui
    difference() {
        union() {
            facet([[-3,2],[3,2],[7,-14],[10,-17],[5,-20],[0,-19],[-5,-20],[-10,-17],[-7,-14]],
                  [[-0.7,-7],[0.7,-7],[3,-15],[0,-17],[-3,-15]],8);
            for (s=[-1,1]) scale([s,1,1])
                facet([[4,-12],[10,-14],[13,-19],[6,-21],[2,-17]],[[6,-15],[9,-16],[10,-18],[5,-17]],4);
        }
        for (s=[-1,1]) scale([s,1,1]) translate([0,0,-1]) linear_extrude(8)
            polygon([[4,-17],[9,-17],[10,-18.5],[6,-19]]);
    }
}
module menpo() translate([LG_XC,CV_Y[0]-CV_FACE_T,0]) rotate([90,0,0]) menpo_relief();
// Ma trai: gap tu vach hong ve phia cam bien, de ho dau do va dai oc.
module probe_wing() {
    x = PRB[0]; y = CV_Y[1];
    hull() {
        span([CV_X[0], CV_X[0]+CV_W], [CV_Y[0]+3, CV_Y[0]+5], [-39,-16]);
        span([x-8, x-6], [y-2, y], [PRB_SKIRT_Z+4,-20]);
    }
    hull() {
        span([CV_X[0], CV_X[0]+CV_W], [CV_Y[0]+3, CV_Y[0]+5], [-39,-37]);
        span([x-8, x-6], [y-2, y], [PRB_SKIRT_Z+4,PRB_SKIRT_Z+6]);
        span([x+5, x+7], [y-2, y], [PRB_SKIRT_Z,PRB_SKIRT_Z+2]);
    }
    // Mat chan phia truoc, tua vao canh vat duoi mat na
    hull() {
        span([CV_X[0], CV_X[0]+CV_W], [CV_Y[0]+3,CV_Y[0]+5], [-39,-16]);
        span([x-8,x+6], [y-2,y], [-24,-20]);
    }
}
module carriage_cover() {
    difference() {
        union() {
            difference() {
                cover_shell();
                cover_shell(CV_W);
                span(CV_X, [CV_Y[0]+CV_W, CV_Y[1]+1], [CV_Z[1]-CV_W, CV_Z[1]+1]);
                span([CV_X[0] - 1, CV_X[1] + 1], [CV_BEAM_Y, CV_Y[1] + 1], [CV_BEAM_Z, CV_Z[1] + 1]);   // tranh thanh X
            }
            probe_wing();
            span([CV_X[0],CV_X[0]+CV_W], [CV_Y[1]-1,CV_EAR_Y], [-8,8]);
            hull() {
                span([19,CV_X[1]-EPS], [CV_BOLT_Y-3.5,CV_EAR_Y], [-8,8]);
                span([CV_X[1]-CV_W-EPS,CV_X[1]-EPS], [CV_BOLT_Y-13,CV_EAR_Y], [-8,8]);
            }   // tai phai + gan vat 45 do

        }
        cover_intake();
        // Bon khe moi ben, xuyen ca hai lop ma trai
        for (i=[0:3]) hull() for (k=[0,1])
            xhole([CV_Y[1]-6.5-6.6*i-5*k,-23-14*k],4,PRB[0]-10,CV_X[1]+1);

        // Hai khe cho day rut 2.5 mm o hong phai
        for (y = [CV_Y[1]-17, CV_Y[1]-10])
            span([CV_X[1]-CV_W-1,CV_X[1]+1], [y-1,y+1], [-18,-14]);
        // 2 vit M3 ngang vao 2 de servo (x = -39 va x = 19 la mat de)
        xhole([CV_BOLT_Y, 0], M3, CV_X[0] - 1, CV_X[0] + CV_W + 1);
        xhole([CV_BOLT_Y, 0], M3, 18, CV_X[1] + 1);
        xhole([CV_BOLT_Y, 0], M3_HEAD + 0.4, CV_X[1] - 3, CV_X[1] + 1);
        // khe day servo/quat ra phia tren-sau
        span([-18, -8], [CV_Y[1] - 6, CV_Y[1] + 1], [CV_Z[0] - 1, CV_Z[0] + CV_W + 1]);
    }
}

// ---------- Logo phat sang ----------
// Chu dat tung ky tu (textmetrics) de biet tam B va O; thanh noi doc LG_BAR giu phan long chu dinh vao vach.
LG_TEXT = "CUBION";  LG_SIZE = 9;  LG_FONT = "Liberation Sans:style=Bold";
LG_XC = (CV_X[0]+CV_X[1])/2;  LG_ZC = 18;  LG_BAR = 1.2;  LG_PAD = 2;
LG_ADV = [for (c = LG_TEXT) textmetrics(c, size = LG_SIZE, font = LG_FONT).advance[0]];
LG_W = textmetrics(LG_TEXT, size = LG_SIZE, font = LG_FONT).advance[0];
function lg_x0(i) = LG_XC - LG_W / 2 + (i == 0 ? 0 : [for (k = [0 : i - 1]) 1] * [for (k = [0 : i - 1]) LG_ADV[k]]);
LG_H = textmetrics(LG_TEXT, size = LG_SIZE, font = LG_FONT).size[1];
LG_SCREW_X = [LG_XC - LG_W / 2 - 4, LG_XC + LG_W / 2 + 4];
DF_X = [LG_SCREW_X[0] - 3.5, LG_SCREW_X[1] + 3.5];  DF_Z = [LG_ZC - 7, LG_ZC + 7];
DF_Y = [CV_Y[0] + CV_W, CV_Y[0] + CV_W + 7];         // tam khuech tan ap mat trong vach truoc
LED_L = 51;  LED_W = 10.6;  LED_T = 3.2;               // doan LED WS2812B 60 bong/m, 3 bong, rong 10
module logo_tf() translate([0, CV_Y[0], 0]) rotate([-90, 0, 0]) mirror([0, 1, 0]) children();   // mat phang chu: x, z
module logo_2d(o = 0) difference() {
    for (i = [0 : len(LG_TEXT) - 1]) translate([lg_x0(i), LG_ZC - LG_H / 2]) offset(delta = o)
        text(LG_TEXT[i], size = LG_SIZE, font = LG_FONT);
    for (i = [0 : len(LG_TEXT) - 1]) if (LG_TEXT[i] == "B" || LG_TEXT[i] == "O")
        let(m = textmetrics(LG_TEXT[i], size = LG_SIZE, font = LG_FONT))
            translate([lg_x0(i) + m.position[0] + m.size[0] / 2 - LG_BAR / 2 + o, LG_ZC - 10]) square([LG_BAR - 2 * o, 20]);
}
module logo_diffuser() {
    difference() {
        union() {
            span(DF_X, DF_Y, DF_Z);
            logo_tf() translate([0, 0, EPS-CV_FACE_T]) linear_extrude(CV_W+CV_FACE_T) logo_2d(-0.15);     // chu nho vao lo khoet, phang mat ngoai
        }
        for (x = LG_SCREW_X) {
            yhole([x, LG_ZC], 7.4, DF_Y[0] - 1, DF_Y[0] + LG_PAD + 0.2);          // nhuong de vit
            yhole([x, LG_ZC], 2.4, DF_Y[0] - 1, DF_Y[1] + 1);
            yhole([x, LG_ZC], 4.2, DF_Y[1] - 2, DF_Y[1] + 1);
        }
        span([LG_XC - LED_L / 2, LG_XC + LED_L / 2], [DF_Y[1] - LED_T, DF_Y[1] + 1], [LG_ZC - LED_W / 2, LG_ZC + LED_W / 2]);   // hoc LED
        span([LG_XC + LED_L / 2 - 1, DF_X[1] + 1], [DF_Y[1] - 1.5, DF_Y[1] + 1], [LG_ZC - 2, LG_ZC + 2]);                    // ranh day ra
    }
}
// Doan LED WS2812B (mua san): de PCB + 3 bong 5050 huong ra truoc (-y)
module logo_led() {
    color(C_PCB) span([LG_XC - 25, LG_XC + 25], [DF_Y[1] - 1, DF_Y[1]], [LG_ZC - 5, LG_ZC + 5]);
    color([0.95, 0.95, 0.95]) for (i = [-1 : 1]) span([LG_XC + i * 16.7 - 2.5, LG_XC + i * 16.7 + 2.5], [DF_Y[1] - 2.6, DF_Y[1] - 1], [LG_ZC - 2.5, LG_ZC + 2.5]);
}

// ---------- Nep che ranh 3030 (mua san) ----------
// strip(p, dir, len, n): p = diem dau tren mat ngoai tai tam ranh, dir = truc doc, n = phap tuyen ra ngoai
C_STRIP = [0.16, 0.62, 0.28];
module strip(p, dir, len, n) color(C_STRIP) {
    c = p + dir * len / 2 + n * 0.25;
    translate(c) cube([for (i = [0 : 2]) dir[i] != 0 ? len : n[i] != 0 ? 1.5 : 9], center = true);
}
module slot_strips() {
    L = CL + 2;                                       // chua cho op goc
    zm = (MID_Z[0] + MID_Z[1]) / 2;
    // mat truoc: 2 tru truoc + dam truoc tren/duoi
    for (x = [E / 2, FX[1] - E / 2]) strip([x, 0, FZ[0] + L], [0, 0, 1], TOP - FZ[0] - 2 * L, [0, -1, 0]);
    for (z = [FZ[0] + E / 2, TOP - E / 2]) strip([L, 0, z], [1, 0, 0], FX[1] - 2 * L, [0, -1, 0]);
    // mat trai: 2 tru + dam canh tren/giua/duoi
    for (y = [E / 2, FY[1] - E / 2]) strip([0, y, FZ[0] + L], [0, 0, 1], TOP - FZ[0] - 2 * L, [-1, 0, 0]);
    for (z = [FZ[0] + E / 2, zm, TOP - E / 2]) strip([0, L, z], [0, 1, 0], FY[1] - 2 * L, [-1, 0, 0]);
    // mat phai: 2 tru + dam canh duoi (dam tren/giua co ga cuon)
    for (y = [E / 2, FY[1] - E / 2]) strip([FX[1], y, FZ[0] + L], [0, 0, 1], TOP - FZ[0] - 2 * L, [1, 0, 0]);
    strip([FX[1], L, FZ[0] + E / 2], [0, 1, 0], FY[1] - 2 * L, [1, 0, 0]);
    // mat tren: 2 dam canh + dam truoc + dam sau
    for (x = [E / 2, FX[1] - E / 2]) strip([x, L, TOP], [0, 1, 0], FY[1] - 2 * L, [0, 0, 1]);
    for (y = [E / 2, FY[1] - E / 2]) strip([L, y, TOP], [1, 0, 0], FX[1] - 2 * L, [0, 0, 1]);
}

module trim_print(part = PART, side = SIDE) {
    if (part == "corner_cap_top")    translate([0, 0, CT]) rotate([180, 0, 0]) corner_cap(true);       // nap tren up xuong
    if (part == "corner_cap_bottom") rotate([0, -90, 0]) translate([CT, 0, 0]) corner_cap(false);      // mat ngoai x up xuong
    if (part == "xy_motor_cover") { m = mc_m(side); translate([0, 0, MOTOR_FACE_Z]) rotate([180, 0, 0]) translate([-m[0], -m[1], 0]) xy_motor_cover(side); }   // up nguoc: tai bat nam tren ban
    if (part == "carriage_cover") translate([0, 0, -CV_Y[0]]) rotate([90, 0, 0]) carriage_cover();
    if (part == "menpo") menpo_relief();
    if (part == "intake_grille") translate([0,0,CV_FACE_T-CV_Y[0]]) rotate([90,0,0]) intake_grille();
    if (part == "logo_diffuser")  translate([0, 0, DF_Y[1]]) rotate([-90, 0, 0]) logo_diffuser();           // mat sau (hoc LED) up xuong, chu huong len
}

trim_print();
