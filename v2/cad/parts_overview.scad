// Tat ca chi tiet in PETG (moi loai 1 cai), xep theo huong in, de xem tong the.
use <parts/xy_joint.scad>
use <parts/corner_parts.scad>
use <parts/carriage.scad>
use <parts/tool.scad>
use <parts/dock.scad>
use <parts/z_parts.scad>
use <parts/misc_parts.scad>
use <parts/electronics.scad>
use <parts/endstops.scad>
use <parts/umbilical.scad>
use <parts/spool_rack.scad>
use <parts/trim.scad>
use <parts/rod_parts.scad>

G = 130;
module cell(i, j) translate([i * G, j * G, 0]) children();

color([0.30, 0.30, 0.32]) {
    cell(0, 0) xy_joint_print("L");
    cell(1, 0) xy_joint_print("R");
    cell(2, 0) carriage_print("x_carriage");
    cell(3, 0) carriage_print("lock_hub");
    cell(3.5, 0) carriage_print("duct");
    cell(4.4, 0) tool_print("tool_plate");
    cell(0, 1) tool_print("v6_clamp");
    cell(1.4, 1) dock_print();
    cell(2.2, 1) z_print("z_carriage");
    cell(2.8, 1) z_print("z_carriage_mirror");
    cell(3.6, 1) z_print("z_motor_mount");
    cell(4.4, 1) misc_print("foot");
    cell(0, 2) corner_print("front_idler", "L");
    cell(0.6, 2) corner_print("front_idler", "R");
    cell(1.4, 2) corner_print("motor_mount", "L");
    cell(2.4, 2) corner_print("motor_mount", "R");
    cell(3.6, 2) elec_print("panel_spacer");
    cell(0, 3) elec_print("psu_cap");
    cell(1.2, 3) elec_print("psu_clip");
    cell(2.0, 3) elec_print("board_cover");
    cell(3.8, 3) endstop_print("y_endstop_mount");
    cell(4.4, 3) umbilical_print();
    cell(0, 4) spool_print("spool_holder_low");
    cell(1.4, 4) spool_print("spool_holder_high");
    cell(2.6, 4) spool_print("spool_hub");
    cell(3.4, 4) spool_print("spool_collar");
    cell(4.3, 4) trim_print("intake_grille");
    // v2: giu ti truot
    cell(0, 5) rod_print("y_block", "L");
    cell(0.7, 5) rod_print("y_block", "R");
    cell(1.5, 5) rod_print("y_rod_clamp");
    cell(1.9, 5) rod_print("y_rod_clamp_mirror");
    cell(2.4, 5) rod_print("z_rod_clamp");
    cell(2.8, 5) rod_print("z_rod_clamp_mirror");
    cell(3.3, 5) z_print("z_bearing_cap");
}
// chi tiet xanh la (op) va tam khuech tan logo (PETG trong)
color([0.25, 0.65, 0.35]) {
    cell(0.6, 1) tool_print("cowl", 1);
    cell(0, 6) trim_print("corner_cap_top");
    cell(0.6, 6) trim_print("corner_cap_bottom");
    cell(1.3, 6) trim_print("xy_motor_cover", "L");
    cell(2.1, 6) trim_print("xy_motor_cover", "R");
    cell(3.1, 6) trim_print("carriage_cover");
    cell(4.3, 5) trim_print("menpo");
}
color([0.85, 0.92, 1.0]) cell(4.2, 6) trim_print("logo_diffuser");
