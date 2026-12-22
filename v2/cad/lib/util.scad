// Ham tien ich hinh hoc dung chung

// Hop co min-corner o p, kich thuoc s
module box(p, s) { translate(p) cube(s); }

// Hop theo khoang [x0,x1],[y0,y1],[z0,z1]
module span(x, y, z) {
    translate([x[0], y[0], z[0]]) cube([x[1]-x[0], y[1]-y[0], z[1]-z[0]]);
}

// Lo tru theo truc Z, tu z0 len z1
module zhole(xy, d, z0, z1) {
    translate([xy[0], xy[1], z0]) cylinder(d = d, h = z1 - z0);
}

// Lo tru theo truc Y, tu y0 den y1
module yhole(xz, d, y0, y1) {
    translate([xz[0], y0, xz[1]]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0);
}

// Lo tru theo truc X, tu x0 den x1
module xhole(yz, d, x0, x1) {
    translate([x0, yz[0], yz[1]]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0);
}

// Hoc dai oc luc giac M3 theo truc Z
module nut_trap_z(xy, z0, h = 2.8) {
    translate([xy[0], xy[1], z0]) cylinder(d = 6.6, h = h, $fn = 6);
}

// Ranh (slot) theo truc Z: tru keo dai theo vector dir
module zslot(xy, d, len, dir, z0, z1) {
    hull() {
        zhole(xy, d, z0, z1);
        zhole(xy + dir * len, d, z0, z1);
    }
}

// Hop vat deu 12 canh (kieu khoi lap phuong vat goc Rat Rig): khoang [x0,x1],[y0,y1],[z0,z1], vat c
module cbox(x, y, z, c) {
    hull() {
        span([x[0] + c, x[1] - c], [y[0] + c, y[1] - c], z);
        span([x[0] + c, x[1] - c], y, [z[0] + c, z[1] - c]);
        span(x, [y[0] + c, y[1] - c], [z[0] + c, z[1] - c]);
    }
}

// Vat toan bo canh bao ngoai cua chi tiet: chi bo vat lieu o mep ngoai, khong doi lo va mat lap
module chamfer_env(x, y, z, c) {
    intersection() { children(); cbox(x, y, z, c); }
}
