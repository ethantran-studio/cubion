// Cubion XL - may in 3D CoreXY doi dau in tu dong (tool changer) 4 tool, vung in 235 x 235 x 235.
// Don vi: mm. Goc toa do: goc truoc-trai-duoi cua khung. X: trai -> phai, Y: truoc -> sau, Z: duoi -> tren.

$fn = 48;
EPS = 0.01;
STOCK = true;     // true: dung mo hinh linh kien that (cad/stock/*.stl), false: mo hinh don gian (nhanh hon)

// ---------- Khung 3030 ----------
E       = 30;
FX      = [0, 460];          // be ngang toi thieu cho hanh trinh X 235 + xe X (4 dock nam gon trong hanh trinh)
FY      = [0, 550];          // = YD + 112 (hang tool + dam sau)
FZ      = [20, 565];          // day dam duoi o z = 20 (chan may 10 mm, ban dat o z = 10)
TOP     = FZ[1];
FRAME_W = FX[1] - FX[0];
CX      = (FX[0] + FX[1]) / 2;   // 230: truc doi xung trai/phai
SIDE_L  = FY[1] - FY[0];          // 550: 4 dam canh tren/duoi
POST_L  = FZ[1] - FZ[0] - 2 * E;  // 485: 4 tru goc
CROSS_L = FRAME_W - 2 * E;        // 400: dam truoc/sau, dam dock
MID_Z   = [400, 430];             // 2 dam canh giua (do dau tru Z trai/phai), duoi gantry
MID_L   = SIDE_L - 2 * E;         // 490

// ---------- Vung in ----------
BUILD   = [235, 235, 235];
BUILD_X0 = CX - BUILD[0] / 2;     // 112.5
BUILD_Y0 = 150;
BED_PLATE = [BUILD[0] + 10, BUILD[1] + 10, 8];   // nhom duc 245 x 245 x 8
BED_C   = [CX, BUILD_Y0 + BUILD[1] / 2];   // (230, 267.5)

// ---------- Ti truot + vong bi truot (v2) ----------
// X: 2 ti phi 10 + LM10LUU, Y: 2 ti phi 12 + LM12LUU, Z: 3 ti phi 12 + LM12LUU
LM10L = [10, 19, 55];   // [ti, OD, dai] LM10LUU
LM12L = [12, 21, 57];   // LM12LUU

// ---------- Gantry: ti Y sat mat trong dam canh tren, khoi vong bi Y bat len khop XY ----------
Y_RAIL_X   = [FX[0] + E / 2, FX[1] - E / 2];   // 15, 445: truc goc cua khop XY (giu ten de khong doi hinh hoc curoa)
Y_BLK_FACE = TOP - E - 13;                     // 522: mat tren khop XY = mat duoi khoi vong bi Y
YR_X  = [E + 14, FX[1] - E - 14];              // 44, 416: tam ti Y (cach mat trong dam canh 14)
YR_Z  = TOP - E / 2;                           // 550: ngang tam dam canh tren
YR_Y  = [FY[0] + E, FY[1] - E];                // khoang giua mat sau dam truoc va mat truoc dam sau (490)
YR_L  = 488;                                   // ti Y 488: ho 1 mm moi dau cho de lap
YR_Y0 = (YR_Y[0] + YR_Y[1] - YR_L) / 2;        // 31
YC_W  = 16;                                    // be day kep ti Y (theo y)
// Do sau tinh tu mat block Y xuong: de 5 | khe curoa B 10 | tam 4 | khe curoa A 10 | tam 5 | hop 30 (dau thanh X)
J_BASE = [-5, 0];
J_GB   = [-15, -5];
J_PL2  = [-19, -15];
J_GA   = [-29, -19];
J_PL1  = [-34, -29];
J_BOX  = [-64, -34];
Z_BA   = Y_BLK_FACE + (J_GA[0] + J_GA[1]) / 2;   // 498
Z_BB   = Y_BLK_FACE + (J_GB[0] + J_GB[1]) / 2;   // 512
GA_ABS = [Y_BLK_FACE + J_GA[0], Y_BLK_FACE + J_GA[1]];
GB_ABS = [Y_BLK_FACE + J_GB[0], Y_BLK_FACE + J_GB[1]];
X_BEAM_ZC = Y_BLK_FACE + (J_BOX[0] + J_BOX[1]) / 2;   // 473
J_IDL_X  = 28;                        // idler khop XY cach tam ray Y
J_X      = [-14, 44];                 // be rong khop (local, +x vao trong)
X_BEAM   = [Y_RAIL_X[0] + J_X[1], Y_RAIL_X[1] - J_X[1]];   // 59 .. 401: mat trong 2 khop XY
XR_L     = 370;                                              // 2 ti X phi 10 dai 370
XR_X0    = CX - XR_L / 2;                                    // 45: ngam 14 mm trong moi khop
// yb = tam block Y = tam thanh X theo Y. Mat khop toolhead (yc) = yb + 38.
YC_OFF   = 38;
// Duong curoa X (song song thanh X, tren mat thanh), so voi yb
BELT_DY  = 24;

// ---------- CoreXY ----------
R_P      = 6.5;
X_IN_L   = Y_RAIL_X[0] + J_IDL_X - R_P;   // 36.5
X_OUT_L  = X_IN_L - 2 * R_P;              // 23.5
X_IN_R   = FRAME_W - X_IN_L;
X_OUT_R  = FRAME_W - X_OUT_L;
MOTOR_BODY = 48;                           // NEMA17 48 mm (17HS4401S hoac 17HS8401) cho XY
NEMA_HALF  = 21.15;
Y_BACK_B = FY[1] - E - 0.5 - NEMA_HALF + R_P;   // 504.85
Y_BACK_A = Y_BACK_B - 11;
Y_FRONT  = E + 1;                                // 31
MOTOR_A  = [X_OUT_R - R_P, Y_BACK_A - R_P];
MOTOR_B  = [X_OUT_L + R_P, Y_BACK_B - R_P];
IDL_BL_A = [X_IN_L + R_P, Y_BACK_A - R_P];
IDL_BR_B = [X_IN_R - R_P, Y_BACK_B - R_P];
IDL_FL_B = [X_OUT_L + R_P, Y_FRONT + R_P];
IDL_FR_A = [X_OUT_R - R_P, Y_FRONT + R_P];
MOTOR_FACE_Z = Z_BA - 14.25;
MOTOR_PLATE  = [MOTOR_FACE_Z, MOTOR_FACE_Z + 6];
function xy_cover_holes(m) = [for (s = [-1, 1]) [m[0] + s * 12, m[1] - NEMA_HALF - 8]];   // 2 oc cay M3 bat nap che dong co XY
CAP_Z        = [GB_ABS[1] + 0.5, GB_ABS[1] + 4.5];
CB_X_L       = [FX[0], 80];
CB_X_R       = [FX[1] - 80, FX[1]];
FI_X_L       = [FX[0], 50];
FI_Y         = [E, 50];

// ---------- Xe X + khop doi tool ----------
// Goc local "khop": x = tam xe X, y = mat khop (bi thep) huong ra sau, z = tam khoa.
// Thanh X xuyen qua xe, ray X nam tren dinh thanh, tool treo phia sau mat khop.
ZC       = X_BEAM_ZC - E / 2 - 12;       // 446: tam khoa / tam khop
XR       = [[-50, 37], [-21, 33]];       // 2 ti X (y, z) trong he khop: truoc / sau, cach nhau 29 theo y
XBR_R    = 11.5;                          // ban kinh noi vong bi X tren xe
CV_TOP   = 55;                            // dinh mat na xe X (he khop)
CAR_HW   = 32;                            // nua be rong tam xe
KM_BALL  = 6;                             // bi thep 6 mm
KM_PTS   = [[-19, 13], [19, 13], [0, -26]];   // vi tri 3 bi (x, z), tam tam giac o (0, 0)
KM_GAP   = 3.74;                          // mat khop -> mat truoc tam tool (bi 6 tren cap chot 3 cach 5)
TP_T     = 12;                            // day tam tool
TP_X     = [-27, 27];
TP_Z     = [-34, 46];
TP_Y     = [KM_GAP, KM_GAP + TP_T];       // [3.74, 15.74]
LOCK_PIN_Y = 9.5;                         // tam chot ngang cua truc khoa (sau mat khop)
// Tool: Orbiter 2.0 + V6. Truc hotend cach mat khop 32 mm
T_AX_Y   = 32;
V6_TOP_Z = -16;
V6_LEN   = 62.3;
NOZZLE_DZ = V6_TOP_Z - V6_LEN;            // -78.3
NOZZLE_Z  = ZC + NOZZLE_DZ;               // 367.7
NOZZLE_DY = YC_OFF + T_AX_Y;              // dau phun = yb + 70
// Hanh trinh
YC_MIN   = 118;                           // khop XY cach khoi idler truoc 3 mm
YC_SAFE  = BUILD_Y0 + BUILD[1] - T_AX_Y + 2;   // 355: duong chay X khi doi tool (truoc hang tool dang do)
YD       = YC_SAFE + 83;                  // 438: mat khop khi tool nam trong dock
CB_Y     = [YD - YC_OFF + 47, FY[1] - E];          // khoi goc sau: truoc = sau khop XY o hanh trinh lon nhat
XC_MIN   = 104;
XC_MAX   = FRAME_W - XC_MIN;

// ---------- Dock: 4 tool mot hang o mat sau ----------
N_TOOL    = 4;
TOOL_PITCH = 60;
function tool_x(i) = CX + (i - (N_TOOL - 1) / 2) * TOOL_PITCH;   // 140 .. 320
DOCK_BEAM_Z = [ZC + 25, ZC + 55];         // dam 3030 ngang o mat sau, do 4 tay dock
DOCK_PIN = [[-18, 40], [18, 40]];         // 2 chot thep 4 mm (x, z local tool) cam vao tai tren tam tool
HOOD_Y0  = TP_Y[1] + 0.5;                 // mat truoc tay dock (local tool)

// ---------- Truc Z: 3 cum (trai, phai, sau-giua), moi cum 1 ti phi 12 330 + LM12LUU + vit T8 300 ----------
ZP_Y      = [BED_C[1] - 85, BED_C[1] - 55];   // 182.5 .. 212.5                   // tru Z trai/phai (3030 dung o mat ben)
ZR_L      = 330;
ZR_Z      = [FZ[0] + E, FZ[0] + E + ZR_L]; // 50 .. 380 (kep tren duoi ot tool trong dock)
ZR_U      = 1.5;                          // tam ti so voi goc cum (u), mat tru o u = -ZD_FACE
ZD_FACE   = 13;
ZK_H      = 14;                           // cao kep ti Z
LS_L      = 300;
ZM_FACE   = 55;                           // mat dong co Z (than thong xuong, cach ban 5 mm)
BED_GAP   = 15;                           // cot do ban
BED_FR    = 20;                           // khung ban bang 2020
ZCAR_DZ   = BED_PLATE[2] + BED_GAP + BED_FR / 2;   // mat ban -> tam khung ban (33)
BED_TOP_MAX = NOZZLE_Z;
BED_TOP_MIN = NOZZLE_Z - BUILD[2] - 5;
BED_SUP   = [[CX - 88, ZP_Y[0] + 15 + 28], [CX + 88, ZP_Y[0] + 15 + 28], [CX + 28, BED_C[1] + 100]];   // 3 cot do ban
// 3 cum Z: [goc (x,y) cach mat tru ZD_FACE, u = huong vao trong, v = huong ben vit]
ZD_L = [[E + ZD_FACE, (ZP_Y[0] + ZP_Y[1]) / 2], [1, 0], [0, 1]];
ZD_R = [[FX[1] - E - ZD_FACE, (ZP_Y[0] + ZP_Y[1]) / 2], [-1, 0], [0, 1]];
ZD_B = [[CX, FY[1] - E - ZD_FACE], [0, -1], [1, 0]];
ZD_ALL = [ZD_L, ZD_R, ZD_B];
ZLS_UV = [25, -35];                       // vit T8 so voi goc cum (u, v)
ZBAR_V = 28;                              // tam thanh khung ban 2020 lech theo v (tranh lo bat block)
function zd_ls(d) = d[0] + d[1] * ZLS_UV[0] + d[2] * ZLS_UV[1];

// ---------- Lo bat ----------
M3 = 3.4;  M3_HEAD = 6.2;  M3_NUT = 6.6;  M3_INSERT = 4.0;
MF = 6.4;  MF_HEAD = 10.5;     // M6 + con truot rang 8 cho 3030
M5 = 5.5;  M5_HEAD = 9.5;
M8 = 8.4;

// ---------- Dien tu (mat ngoai phia sau) ----------
// Toa do cuc bo cua tam: "x" = chieu sau (am = ra ngoai), "y" = ngang (= x the gioi), z giu nguyen.
// elec_tf() (parts/electronics.scad) dua toa do nay ra mat sau: x_tg = y, y_tg = FY[1] - x.
PNL_GAP = 6;
PNL_X   = [-PNL_GAP - 3, -PNL_GAP];                 // tam mica 3 mm
PX      = PNL_X[0];                                 // mat ngoai tam (huong ra sau may)
PNL_Y   = [FX[0], FX[1]];
PNL_Z   = [FZ[0], 460];
PNL_BOLTS = concat([for (y = [FX[0] + E / 2, FX[1] - E / 2], z = [300, 440]) [y, z]],
                   [for (y = [130, 400]) [y, FZ[0] + E / 2]]);   // 6 x M6 vao ranh tru sau trai/phai, dam sau duoi
EW = 3;

// ---------- Trang thai mo phong ----------
yb      = 230;    // tam block Y
xc      = CX;     // tam xe X
bed_top = 250;    // cao mat ban
TOOL    = 0;      // tool dang gan tren xe (0..3), -1 = khong co

// Mat na xe X trong he toa do khop
CV_X = [-41, 30]; CV_Y = [-65, -27]; CV_Z = [-61, CV_TOP]; CV_W = 2;
CV_BEAM_Y = XR[0][0] - XBR_R - 1;        // khoang tranh noi vong bi X trong mat na
CV_BEAM_Z = XR[0][1] - XBR_R - 0.5;
CV_FAN_Z = -29;
CV_GRILLE_R = 22.5;
CV_FACE_T = 1.8;                          // mat den nam phia ngoai vo xanh
CV_FACE_G = 0.25;                         // khe moi ben khi luon chan vit
CV_BOLT_Y = -26;                           // tranh gan tai servo, con 5.1 mm den mat tua
CV_EAR_Y = CV_BOLT_Y+3.5;
PRB = [-40, -17];                          // tam cam bien tren xe
PRB_SKIRT_Z = NOZZLE_DZ + 12;              // chan op cach mat ban khi in
DOCK_BOLT_X = 14;
DOCK_BOLT_Z = (DOCK_BEAM_Z[0] + DOCK_BEAM_Z[1])/2 - ZC;
CV_PEGS = [for (s=[-1,1]) [(CV_X[0]+CV_X[1])/2+s*23,CV_FAN_Z-14]];
