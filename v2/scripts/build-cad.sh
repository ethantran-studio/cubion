#!/usr/bin/env bash
# Xuat STL cho moi chi tiet in PETG, anh xem truoc vao docs/images va model cho preview web.
# Chay tu thu muc goc du an: ./scripts/build-cad.sh
# Ten file co _xN nghia la in N cai (file chi chua 1 cai).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CAD="$ROOT/cad"; STL="$CAD/stl"; IMG="$ROOT/docs/images"
mkdir -p "$STL" "$IMG"
OS="openscad --backend Manifold"

stl() { # file ten -D...
  local f="$1" name="$2"; shift 2
  local log
  if ! log=$($OS -o "$STL/$name.stl" "$@" "$CAD/parts/$f" 2>&1) || [[ "$log" == *WARNING* || "$log" == *ERROR* || ! -s "$STL/$name.stl" ]]; then
    echo "$name: $log" >&2
    exit 1
  fi
  echo "  $name.stl"
}

echo "Xuat STL..."
rm -f "$STL"/*.stl
stl xy_joint.scad      xy_joint_L          -D 'SIDE="L"'
stl xy_joint.scad      xy_joint_R          -D 'SIDE="R"'
stl corner_parts.scad  front_idler_L       -D 'PART="front_idler"' -D 'SIDE="L"'
stl corner_parts.scad  front_idler_R       -D 'PART="front_idler"' -D 'SIDE="R"'
stl corner_parts.scad  motor_mount_L       -D 'PART="motor_mount"' -D 'SIDE="L"'
stl corner_parts.scad  motor_mount_R       -D 'PART="motor_mount"' -D 'SIDE="R"'
stl carriage.scad      x_carriage          -D 'PART="x_carriage"'
stl carriage.scad      lock_hub            -D 'PART="lock_hub"'
stl carriage.scad      part_fan_duct       -D 'PART="duct"'
stl tool.scad          tool_plate_x4       -D 'PART="tool_plate"'
stl tool.scad          v6_clamp_x4         -D 'PART="v6_clamp"'
for n in 1 2 3 4; do
stl tool.scad          tool_cowl_$n         -D 'PART="cowl"' -D NUM=$n
done
stl dock.scad          dock_hood_x4
stl z_parts.scad       z_carriage_x2       -D 'PART="z_carriage"'
stl z_parts.scad       z_carriage_mirror   -D 'PART="z_carriage_mirror"'
stl z_parts.scad       z_motor_mount_x3    -D 'PART="z_motor_mount"'
stl z_parts.scad       z_bearing_cap_x3    -D 'PART="z_bearing_cap"'
stl rod_parts.scad     y_block_L           -D 'PART="y_block"' -D 'SIDE="L"'
stl rod_parts.scad     y_block_R           -D 'PART="y_block"' -D 'SIDE="R"'
stl rod_parts.scad     y_rod_clamp_x2      -D 'PART="y_rod_clamp"'
stl rod_parts.scad     y_rod_clamp_mirror_x2 -D 'PART="y_rod_clamp_mirror"'
stl rod_parts.scad     z_rod_clamp_x4      -D 'PART="z_rod_clamp"'
stl rod_parts.scad     z_rod_clamp_mirror_x2 -D 'PART="z_rod_clamp_mirror"'
stl endstops.scad      y_endstop_mount
stl umbilical.scad     umbilical_clip_x5
stl spool_rack.scad    spool_holder_low_x2  -D 'PART="spool_holder_low"'
stl spool_rack.scad    spool_holder_high_x2 -D 'PART="spool_holder_high"'
stl spool_rack.scad    spool_hub_x8        -D 'PART="spool_hub"'
stl spool_rack.scad    spool_collar_x4     -D 'PART="spool_collar"'
stl misc_parts.scad    foot_x4             -D 'PART="foot"'
stl electronics.scad   psu_cap             -D 'PART="psu_cap"'
stl electronics.scad   psu_clip            -D 'PART="psu_clip"'
stl electronics.scad   board_cover         -D 'PART="board_cover"'
stl electronics.scad   panel_spacer_x6     -D 'PART="panel_spacer"'
stl trim.scad          corner_cap_top_x4    -D 'PART="corner_cap_top"'
stl trim.scad          corner_cap_bottom_x4 -D 'PART="corner_cap_bottom"'
stl trim.scad          xy_motor_cover_L     -D 'PART="xy_motor_cover"' -D 'SIDE="L"'
stl trim.scad          xy_motor_cover_R     -D 'PART="xy_motor_cover"' -D 'SIDE="R"'
stl trim.scad          menpo               -D 'PART="menpo"'
stl trim.scad          intake_grille       -D 'PART="intake_grille"'
stl trim.scad          carriage_cover       -D 'PART="carriage_cover"'
stl trim.scad          logo_diffuser_clear  -D 'PART="logo_diffuser"'

echo "Xuat anh..."
png() { # ten camera file [-D...]
  local name="$1" cam="$2" file="$3"; shift 3
  $OS -o "$IMG/$name.png" --imgsize=1600,1200 --viewall --autocenter \
    --camera="$cam" --colorscheme=Tomorrow "$@" "$file" >/dev/null 2>&1
  echo "  $name.png"
}
A="$CAD/cubion_assembly.scad"

png assembly-front-iso  0,0,0,62,0,325,0 "$A"
png assembly-back-iso   0,0,0,62,0,145,0 "$A"
png assembly-top        0,0,0,0,0,0,0     "$A" --projection=o
png assembly-side       0,0,0,90,0,90,0   "$A" --projection=o
png assembly-frame-only 0,0,0,62,0,325,0 "$A" -D SHOW_XY=false -D SHOW_Z=false -D SHOW_BELTS=false -D SHOW_PRINTED=false
png toolchanger-closeup 0,0,0,72,0,325,0 "$CAD/toolchanger_view.scad"
png x-rods-carriage 0,0,0,61,0,305,0 "$CAD/x_rail_view.scad" -D 'GROUP="none"' --projection=o
png parts-overview      0,0,0,50,0,20,0   "$CAD/parts_overview.scad"

echo "Xuat model cho preview web..."
PV="$ROOT/preview/models"; mkdir -p "$PV"; rm -f "$PV"/*.3mf
$OS -o /tmp/cubion-cfg.echo -D 'GROUP="config"' "$A" >/dev/null 2>&1
CFG=$(sed -n 's/^ECHO: "CFG\(.*\)"$/\1/p' /tmp/cubion-cfg.echo)
printf '%s\n' "$CFG" > "$PV/config.json"
COWLS=$(python3 -c 'import json,sys; print(*(f"cowl_{i+1}" for i in range(len(json.load(sys.stdin)["TOOL_X"]))))' < "$PV/config.json")
for G in static gantry carriage tool_core $COWLS bed; do
  # moi nhom xuat o vi tri goc (yb = xc = 0, tam khung ban z = 0); trang web tu dich chuyen
  $OS -o "$PV/$G.3mf" -D "GROUP=\"$G\"" -D yb=0 -D xc=0 -D bed_top=33 "$A" >/dev/null 2>&1
  echo "  $G.3mf"
done
ls "$CAD/stl" | python3 -c "import sys,json;print(json.dumps(sorted(x.strip() for x in sys.stdin if x.strip().endswith('.stl'))))" > "$PV/parts.json"
echo "  config.json, parts.json"
echo "Xong."
