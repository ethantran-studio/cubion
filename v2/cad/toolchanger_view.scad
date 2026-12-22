// Anh can canh co cau doi tool: xe X (khong tool, chot mo) dung truoc dock so 2, cac tool khac dang do. An thanh X cho de nhin.
include <config.scad>
include <lib/util.scad>
include <lib/vitamins.scad>
use <parts/carriage.scad>
use <parts/tool.scad>
use <parts/dock.scad>
use <parts/trim.scad>
C_PETG = [0.07, 0.07, 0.08]; C_ACCENT = [0.16, 0.70, 0.30];
xs = tool_x(1);
translate([xs, YD - 30, ZC]) { carriage_full(C_PETG, 0); color(C_ACCENT) carriage_cover(); color(C_PETG) intake_grille(); color(C_ACCENT) menpo(); color([0.92, 0.96, 1.0]) logo_diffuser(); logo_led(); }
for (i = [0 : N_TOOL - 1]) translate([tool_x(i), YD, ZC]) {
    tool_full(C_PETG, C_ACCENT, i + 1); color(C_ACCENT) dock_hood(); dock_pins();
}
translate([tool_x(0) - 40, FY[1] - E, DOCK_BEAM_Z[0]]) color([0.13, 0.13, 0.14]) cube([tool_x(N_TOOL - 1) - tool_x(0) + 80, E, E]);
