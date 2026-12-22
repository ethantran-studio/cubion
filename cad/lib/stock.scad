// Mo hinh linh kien that (STEP cua hang/cong dong -> STL bang scripts/step2stl.py, nam trong cad/stock/).
// Moi module dat STL vao DUNG he toa do cua mo hinh don gian cung ten trong vitamins.scad,
// nen vitamins.scad chi can goi stock_*() khi STOCK = true.
// Nguon STEP (chi dung tham khao, xem docs/cubion-cad-va-chi-tiet-in.md):
//   e3d_v6       RazorSh4rk/Rudy (cong dong)             orbiter2   orbiterprojects.com (chinh hang, bo dong co 36STH17)
//   ldo_36sth20  PrintersForAnts/Voron-Construct         ebb36      bigtreetech/EBB (chinh hang)
//   fan_5015     Voron-Construct                         fan_3010   therick0996/voron-construct
//   servo_ds3218 elpimous/yellow_robot                   lj12a3     teone81/anycube

STOCK_DIR = "../stock/";

// V6: dinh o z = 0, bec o z = -62.3, khoi nhiet chia ve +y (STL: dinh z = 42.7, khoi nhiet ve +x)
module stock_e3d_v6() translate([0, 0, -42.7]) rotate([0, 0, 90]) import(str(STOCK_DIR, "e3d_v6.stl"));

// Quat 3010: mat sau o x = 0, than x 0..11, tam y = z = 0 (STL: nam trong mat XZ, z 0..30)
module stock_fan3010_x() translate([5.5, 0, -15]) rotate([0, 0, 90]) import(str(STOCK_DIR, "fan_3010.stl"));

// Quat sen 5015: than y 0..15 (mat hut o y = 0), tam truc o (0, 0), mieng thoi x 7.5..27.5 huong -z, mieng o z = -25.4
module stock_blower5015() rotate([0, 180, 0]) import(str(STOCK_DIR, "fan_5015.stl"));

// Servo DS3218: truc ra o (0, 0) huong +y, mat tren than o y = 0, than x -30.6..9.6, z +-10, tai y -8.8..-6
// (STL: truc o x 9.63, z -10, mat tren than y 36.5)
module stock_servo_ds3218() translate([9.63, -36.5, -10]) rotate([0, 180, 0]) import(str(STOCK_DIR, "servo_ds3218.stl"));

// Cam bien LJ12A3-4-Z: dau do o z = 0, than di len (STL: doc theo +x)
module stock_lj12_probe() rotate([0, -90, 0]) import(str(STOCK_DIR, "lj12a3.stl"));

// Orbiter 2.0 + dong co LDO 36STH20 + EBB36. Goc: duong soi tai (0, 0), z = 0 o day vo Orbiter.
// STL Orbiter: duong soi (-1.46, -7.86), day vo z = -10.3; dong co: mat bich y = 2.5, truc (x -7.75, z 9.0).
ORB_FIL = [-1.46, -7.86];
ORB_BOT = -10.3;
module stock_orbiter2() translate([-ORB_FIL[0], -ORB_FIL[1], -ORB_BOT]) {
    import(str(STOCK_DIR, "orbiter2.stl"));
    translate([-7.75, 13.75, 9.0]) rotate([90, 0, 0]) import(str(STOCK_DIR, "ldo_36sth20.stl"));
}
// EBB36: bat sau dong co bang 2 vit dai qua tai dong co; STEP co 2 cot do 20 mm, STL da cat con 8 mm (--zmin -8)
EBB_POST = 8;
module stock_ebb36() translate([-ORB_FIL[0], -ORB_FIL[1], -ORB_BOT])
    translate([17.9, 22.25 + EBB_POST, -8.92]) rotate([0, 0, 180]) rotate([90, 0, 0])
        import(str(STOCK_DIR, "ebb36.stl"));
