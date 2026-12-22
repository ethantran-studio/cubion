// Anh nhin tu tren xuong cum 2 ti X + noi vong bi tren xe X (v2)
include <cubion_assembly.scad>
intersection() {
    union() { xy_gantry(); carriage_at(); active_tool(); }
    span([xc-3*E,xc+3*E],[yb-2*E,yb+2*E],[ZC-70,ZC+80]);
}
