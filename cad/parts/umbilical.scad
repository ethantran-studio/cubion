// Thanh do day (umbilical): 5 que soi thuy tinh 4 x 500 cam tren mat tren dam sau tren.
// 4 que cho 4 tool (dung thang hang dock), 1 que giua cho cap xe X. Que nghieng ra truoc 15 do;
// cap 4 loi + ong PTFE cua moi tool buoc day rut vao dau que roi tha xuong tool. Que cong theo khi tool di xa.
// In PETG. Toa do the gioi.
include <../config.scad>
include <../lib/util.scad>
include <../lib/vitamins.scad>

UB_ROD   = [4, 500];                    // que soi thuy tinh: duong kinh, dai
UB_TILT  = 15;                          // nghieng ra truoc
UB_X     = concat([for (i = [0 : N_TOOL - 1]) tool_x(i)], [CX]);   // 4 tool + xe X (giua T1 va T2)
UB_W     = 22;                          // be rong kep (x)
UB_PL    = [0, 6];                      // tam ap mat sau dam sau tren (y local, tu mat y = 615 ra sau)
UB_PZ    = [-12, 25];                   // z local tu tam ranh (z = 615)
UB_SOCK  = [24, 30];                    // ong cam: chan o z local 24 (tren mat tren khung 9 mm), dai 30
// Goc local: x = tam kep, y = 0 o mat sau khung (y = 615), z = 0 o tam ranh mat sau dam sau tren (z = 615)
module ub_sock_tf() translate([0, 3, UB_SOCK[0]]) rotate([UB_TILT, 0, 0]) children();   // nghieng ve -y (ra truoc)

module umbilical_clip() difference() {
    union() {
        translate([-UB_W / 2, UB_PL[0], UB_PZ[0]]) cube([UB_W, UB_PL[1] - UB_PL[0], UB_PZ[1] - UB_PZ[0]]);
        hull() {
            translate([-UB_W / 2, UB_PL[0], 18]) cube([UB_W, UB_PL[1], 7]);
            ub_sock_tf() cylinder(d = 12, h = UB_SOCK[1]);
        }
        // tai buoc day rut o mat sau ong cam
        ub_sock_tf() translate([-5, 4, UB_SOCK[1] - 12]) difference() {
            cube([10, 4, 8]);
            translate([-1, 1.2, 2]) cube([12, 1.6, 4]);
        }
    }
    ub_sock_tf() translate([0,0,UB_SOCK[1]-1]) cylinder(d1=UB_ROD[0]+0.3,d2=UB_ROD[0]+2.5,h=1+EPS);
    ub_sock_tf() translate([0, 0, 4]) cylinder(d = UB_ROD[0] + 0.3, h = UB_SOCK[1], $fn = 24);
    ub_sock_tf() translate([0, 0, UB_SOCK[1] - 8]) rotate([0, 90, 0]) cylinder(d = 2.6, h = 10);   // vit M3 tu ren khoa que
    // M6 + con truot vao ranh mat sau dam (vit nam ngang, dau vit o mat sau kep)
    yhole([0, 0], MF, -1, UB_PL[1] + 1);
    // khong lan vao dam: cat phan y < 0 duoi mat tren khung (z local 15)
    translate([-50, -50, -50]) cube([100, 50, 65]);
}
module umbilical_clip_at(x) translate([x, FY[1], TOP - E / 2]) umbilical_clip();
module umbilical_clips() for (x = UB_X) umbilical_clip_at(x);
module umbilical_rods() for (x = UB_X) translate([x, FY[1], TOP - E / 2]) ub_sock_tf() translate([0, 0, 4]) fiber_rod(UB_ROD[0], UB_ROD[1]);

// In: nam nghieng, mat ben (x = -UB_W/2) up xuong ban
module umbilical_print() translate([0, 0, UB_W / 2]) rotate([0, -90, 0]) umbilical_clip();
umbilical_print();
