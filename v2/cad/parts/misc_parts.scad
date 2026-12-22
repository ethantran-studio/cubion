// Chi tiet phu: chan may (4 cai). In PETG.
include <../config.scad>
include <../lib/util.scad>

PART = "foot";

// Chan may: dem duoi dam canh duoi, M6 vao ranh day, long dan de cao su
module foot() {
    difference() {
        hull() { span([0, E], [0, E], [-2, 0]); span([2, E - 2], [2, E - 2], [-10, -2]); }
        zhole([E / 2, E / 2], MF, -11, 1);
        zhole([E / 2, E / 2], MF_HEAD, -11, -4);
        span([4, E - 4], [4, E - 4], [-10.01, -9]);
    }
}

module misc_print(part = PART) {
    if (part == "foot") translate([0, 0, 10]) foot();
}

misc_print();
