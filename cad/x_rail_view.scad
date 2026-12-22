// Can canh ga chu L tren block va tiet dien thanh X. Dung -D 'GROUP="none"'.
include <cubion_assembly.scad>
carriage_at();
active_tool();
intersection() {
    union() { x_beam(); x_rail(); }
    span([xc-3*E,xc+3*E],[yb-E,yb+E],[X_BEAM_ZC-E,X_BEAM_ZC+E]);
}
