// Ga cong tac hanh trinh Y (home Y min = phia truoc). In PETG. Toa do the gioi.
// Bat vao mat sau tru truoc-trai (y = 30) bang 2 vit M6 + con truot, duoi khoi idler truoc.
// Cong tac nam mat tren huong +y; mat truoc hop khop XY trai gat can khi khop ve phia truoc.
// Cong tac X nam tren xe X (xem carriage.scad).
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

PART = "y_endstop_mount";

YSW_TOP = FI_Y[1];                   // 50: mat tren cong tac phang voi mat sau khoi idler truoc
YSW_X   = 11;                        // tam be day cong tac
YSW_ZC  = TOP - 89;                       // trong vung hop khop XY (z 523..553)
YB_PL   = [FY[0] + E, FY[0] + E + 5];         // de ap tru: y 30..35
YB_X    = [2, 28];
YB_Z    = [TOP - 114, TOP - 64];                         // duoi khoi idler truoc (z >= 567.5)
YB_BOLTS = [TOP - 106, TOP - 71];                        // 2 vit M6 vao ranh mat sau tru (x = 15)
YB_WALL = [3, YSW_X - SW_W / 2];              // vach giu cong tac (ben ngoai)

module y_switch_tf() translate([YSW_X, YSW_TOP - SW_H, YSW_ZC]) rotate([0, 0, 0]) rotate([-90, 0, 0]) rotate([0, 0, 90]) children();

module y_endstop_mount() chamfer_env(YB_X, [YB_PL[0], YSW_TOP - 2], YB_Z, 1.5) difference() {
    union() {
        span(YB_X, YB_PL, YB_Z);
        span(YB_WALL, [YB_PL[1] - EPS, YSW_TOP - 2], [YSW_ZC - SW_L / 2 - 2, YSW_ZC + SW_L / 2 + 2]);
        // gan tam giac noi vach voi de
        hull() {
            span(YB_WALL, [YB_PL[1] - EPS, YB_PL[1]], [YSW_ZC - SW_L / 2 - 8, YSW_ZC + SW_L / 2 + 8]);
            span(YB_WALL, [YB_PL[1], YSW_TOP - 2], [YSW_ZC - SW_L / 2 - 2, YSW_ZC + SW_L / 2 + 2]);
        }
    }
    for (z = YB_BOLTS) {
        yhole([E / 2, z], MF, YB_PL[0] - 1, YB_PL[1] + 1);
        yhole([E / 2, z], MF_HEAD + 0.5, YB_PL[1] - 1, YB_PL[1] + 20);
    }
    // 2 lo M2 tu ren cho cong tac (vit vao tu phia trong, x+)
    y_switch_tf() for (h = SW_HOLES) translate([h[0], 0, h[1]]) rotate([90, 0, 0]) cylinder(d = 1.8, h = 30, center = true, $fn = 16);
}

module y_endstop() { y_endstop_mount(); }
module y_endstop_vitamins() y_switch_tf() microswitch();

// In: mat ap tru (y = 30) up xuong ban
module endstop_print(part = PART) {
    if (part == "y_endstop_mount") rotate([90, 0, 0]) translate([0, -YB_PL[0], 0]) y_endstop_mount();
}

endstop_print();
