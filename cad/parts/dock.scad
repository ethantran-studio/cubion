// Tay dock (in 4 cai giong nhau). In PETG.
// Bat vao mat truoc dam dock 3030 o mat sau khung (2 vit M6). Dang chac 2 nhanh om 2 ben ong PTFE cua tool;
// moi nhanh mang 1 chot thep 4 x 25 cam vao tai tren tam tool. Tool truot vao theo +y, xe X mo khoa roi lui ra.
// Goc local = goc khop cua tool khi nam trong dock (x = tool_x(i), y = YD, z = ZC).
include <../config.scad>
include <../lib/util.scad>

HD_X   = [-24, 24];
HD_Z   = [33, 47];                         // tren dinh Orbiter (z = 30)
HD_Y1  = FY[1] - E - YD;                   // 82: mat truoc dam dock
FL_Y   = [HD_Y1 - 6, HD_Y1];
FL_Z   = [DOCK_BEAM_Z[0] - ZC, DOCK_BEAM_Z[1] - ZC];   // 25 .. 55
SLOT_X = 5;                                // khe cho ong PTFE + dau noi
SLOT_Y = T_AX_Y + 8;
PIN_IN = 15;                               // chot cam sau vao tay 15 mm, nho ra 10 mm

module dock_hood() chamfer_env(HD_X, [HOOD_Y0, HD_Y1], [FL_Z[0], FL_Z[1]], 2) dock_hood_raw();
module dock_hood_raw() {
    difference() {
        union() {
            span(HD_X, [HOOD_Y0, HD_Y1], HD_Z);                       // than tay
            span(HD_X, FL_Y, FL_Z);                                   // bich bat dam
            for (sx = [-1, 1]) hull() {                               // 2 gan tren
                span(sx > 0 ? [HD_X[1] - 5, HD_X[1]] : [HD_X[0], HD_X[0] + 5], [FL_Y[0] - 20, FL_Y[0]], [HD_Z[1] - EPS, HD_Z[1]]);
                span(sx > 0 ? [HD_X[1] - 5, HD_X[1]] : [HD_X[0], HD_X[0] + 5], [FL_Y[0] - EPS, FL_Y[0]], [HD_Z[1], FL_Z[1]]);
            }
        }
        span([-SLOT_X, SLOT_X], [HOOD_Y0 - 1, SLOT_Y], [HD_Z[0] - 1, HD_Z[1] + 1]);   // khe ong PTFE
        translate([0, SLOT_Y, HD_Z[0] - 1]) cylinder(r = SLOT_X, h = HD_Z[1] - HD_Z[0] + 2);
        // Vat mieng dan ong va lo chot ep
        hull() for (y = [HOOD_Y0-1,HOOD_Y0+5])
            let(w = y < HOOD_Y0 ? SLOT_X+4 : SLOT_X) span([-w,w],[y,y+EPS],[HD_Z[0]-1,HD_Z[1]+1]);
        for (p = DOCK_PIN) translate([p[0],HOOD_Y0-EPS,p[1]]) rotate([-90,0,0]) cylinder(d1=5,d2=3.9,h=0.6);
        for (p = DOCK_PIN) yhole(p, 3.9, HOOD_Y0 - 1, HOOD_Y0 + PIN_IN);              // chot ep chat
        // khoet nhe giua than tay
        span([-16, 16], [SLOT_Y + 8, FL_Y[0] - 4], [HD_Z[0] + 4, HD_Z[1] + 1]);
        // 2 vit M6 + con truot vao ranh mat truoc dam dock
        for (sx = [-1, 1]) {
            // Tha vit tu tren, cho khoa luc giac chu L vao tu mieng hoc
            span([sx*DOCK_BOLT_X-6,sx*DOCK_BOLT_X+6],[FL_Y[0]-22,FL_Y[1]-4],
                 [DOCK_BOLT_Z,FL_Z[1]+1]);
            yhole([sx * DOCK_BOLT_X, DOCK_BOLT_Z], MF, FL_Y[0] - 1, FL_Y[1] + 1);
            yhole([sx * DOCK_BOLT_X, DOCK_BOLT_Z], MF_HEAD + 0.5, FL_Y[0] - 30, FL_Y[1] - 4);
        }
    }
}
// Bao hinh khi tha vit tu tren xuong va day vao lo
module dock_bolt_check() intersection() {
    dock_hood();
    union() for (s=[-1,1]) let(x=s*DOCK_BOLT_X, y=FL_Y[1]-4) {
        hull() for (z=[DOCK_BOLT_Z,FL_Z[1]+6]) yhole([x,z],MF_HEAD,y-19,y-13);
        hull() for (z=[DOCK_BOLT_Z,FL_Z[1]+6]) yhole([x,z],6,y-13,y-1);
        yhole([x,DOCK_BOLT_Z],MF_HEAD,y-19,y);
        yhole([x,DOCK_BOLT_Z],6,y-13,y+12);
    }
}
module dock_pins() for (p = DOCK_PIN) color([0.55, 0.57, 0.60]) yhole(p, 4, HOOD_Y0 + PIN_IN - 25, HOOD_Y0 + PIN_IN);

// In: mat sau bich (ap dam) up xuong ban, than tay dung len; lo chot thang dung cho chinh xac
module dock_print() translate([0, 0, HD_Y1]) rotate([-90, 0, 0]) dock_hood();

dock_print();
