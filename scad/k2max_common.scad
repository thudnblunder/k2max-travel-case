// ============================================================================
// Keychron K2 Max (Plastic Frame, Stock OSA Keycaps) - Shared CAD Library
// Optimized for Bambu Lab P2S (256x256x256 mm) + 0.6 mm TC HF Nozzle
// ============================================================================
// Coordinate convention in ASSEMBLED view:
//   X = Keyboard length (Left = 0, Right = CAV_LEN = 312.94 mm)
//   Y = Keyboard depth  (Front/Spacebar = 0, Rear/F-row = CAV_DEP = 122.94 mm)
//   Z = Keyboard height (Bottom = 0, Sloped Roof = 36.46 -> 45.94 mm)
//
// Print orientation:
//   Every part is oriented with a flat closed endwall on Z = 0 so it prints
//   100% SUPPORT-FREE with continuous hoop perimeters on the Bambu Lab P2S.
// ============================================================================

$fn = 48;

// --- 1. Keychron K2 Max (Plastic Frame, Stock OSA Keycaps) Dimensions ---
KB_LEN        = 311.54;   // X: total length (mm)
KB_DEP        = 121.54;   // Y: total front-to-back depth (mm)
KB_FRONT_H    = 32.06;    // Z: front height with stock OSA keycaps (mm)
KB_REAR_H     = 41.54;    // Z: rear height with stock OSA keycaps (mm)
KB_CHASSIS_FH = 19.50;    // Z: front plastic bezel rim height (below keycaps)
KB_CHASSIS_RH = 29.00;    // Z: rear plastic bezel rim height (below keycaps)

// --- 2. Fit & Clearance Parameters (Tuned for 0.6 mm TC HF Nozzle) ---
CLR_XY        = 0.70;     // Sliding clearance per side around plastic chassis (mm)
CLR_TOP       = 3.80;     // Protective air gap above OSA keycaps (mm)
CLR_BOT       = 0.60;     // Bottom clearance for rubber feet (mm)
SLIDE_TOL     = 0.35;     // Telescoping / slip-fit gap between printed halves (mm)
SNAP_TOL      = 0.25;     // Alignment pin / lap-joint clearance (mm)

// Wall thicknesses matched to multiples of ~0.625 mm extrusion width (0.6 mm nozzle)
WALL_3        = 1.90;     // 3 perimeters
WALL_4        = 2.50;     // 4 perimeters (default strong hardshell)
WALL_5        = 3.15;     // 5 perimeters (heavy-duty / flange zones)
END_WALL      = 5.50;     // Closed endwall thickness (cleanly separates 3.2mm magnets & 1.5mm switch relief)

// --- 3. Magnet Parameters (Edit here if your magnets are a different size!) ---
// Default: standard 6 x 3 mm neodymium disc magnets (press-fit or drop of CA glue)
MAG_D         = 6.25;     // Magnet pocket diameter (mm) -> fits 6 mm magnets
MAG_H         = 3.20;     // Magnet pocket depth (mm)    -> fits 3 mm magnets

// --- 4. Derived Inner Cavity Dimensions ---
CAV_LEN       = KB_LEN + 2 * CLR_XY;            // 312.94 mm
CAV_DEP       = KB_DEP + 2 * CLR_XY;            // 122.94 mm
CAV_FRONT_H   = KB_FRONT_H + CLR_TOP + CLR_BOT; // 36.46 mm
CAV_REAR_H    = KB_REAR_H  + CLR_TOP + CLR_BOT; // 45.94 mm
HALF_X        = CAV_LEN / 2;                    // 156.47 mm

// --- 5. Left-Edge Switch & USB-C Port Relief Pocket ---
// Protects K2 Max USB-C port, Win/Mac toggle, and 2.4G/Cable/BT slider on left edge
SW_Y_START    = 58.0;     // Distance from front edge (mm)
SW_Y_END      = 114.0;    // Distance from front edge (mm)
SW_Z_BOT      = 7.0;      // Bottom of switch zone (mm)
SW_Z_TOP      = 26.0;     // Top of switch zone (mm)
SW_RECESS     = 1.50;     // Recess carved into inner face of left endwall (leaves 4.0 mm behind it)

// --- 6. Flush Magnetic Dongle + USB-C Cable Accessory Pod (Left End) ---
// Attaches cleanly via 4 hidden magnets + 2 alignment pins to the left sleeve's
// closed endwall -> prints 100% support-free on its own outer flat wall!
POD_LEN       = 30.0;     // Total pod thickness along X (mm)
POD_WALL      = 3.0;      // Outer closed endwall of pod (mm)
DONGLE_W      = 16.0;     // 2.4 GHz USB-A dongle pocket Y width (mm)
DONGLE_H      = 8.5;      // 2.4 GHz USB-A dongle pocket Z height (mm)
DONGLE_L      = 21.0;     // 2.4 GHz USB-A dongle pocket X depth (mm)

// ============================================================================
// 2D Cross-Section Helpers (u = Y [0..CAV_DEP], v = Z [0..H(y)])
// ============================================================================

// Standard keyboard inner cavity cross-section (with optional extra expansion)
module k2_inner_profile_2d(extra_offset = 0, r = 3.5) {
    offset(r = r)
    offset(r = -r)
    offset(delta = extra_offset)
    polygon(points = [
        [0,       0],
        [CAV_DEP, 0],
        [CAV_DEP, CAV_REAR_H],
        [0,       CAV_FRONT_H]
    ]);
}

// Smooth rounded wedge outer shell cross-section
module k2_outer_profile_2d(wall = WALL_4, outer_r = 6.5, extra_y = 0, extra_z = 0) {
    offset(r = outer_r)
    offset(r = -outer_r)
    polygon(points = [
        [-wall - extra_y,          -wall],
        [CAV_DEP + wall + extra_y, -wall],
        [CAV_DEP + wall + extra_y, CAV_REAR_H + wall + extra_z],
        [-wall - extra_y,          CAV_FRONT_H + wall + extra_z]
    ]);
}

// Extrude a 2D YZ profile along the X axis from x0 to x1
// Maps 2D (u, v) -> 3D (x0..x1, u, v)
module extrude_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                linear_extrude(height = x1 - x0, convexity = 10)
                    children();
}

// Left-edge switch & port relief pocket carved into inner face of left endwall (X <= 0)
module left_switch_relief_cut() {
    translate([-SW_RECESS, SW_Y_START, SW_Z_BOT])
        cube([SW_RECESS + 1.0, SW_Y_END - SW_Y_START, SW_Z_TOP - SW_Z_BOT]);
}

// ============================================================================
// Magnet & Alignment Pin Primitives (along X axis)
// ============================================================================
// dir = +1 -> pocket opens toward +X (cuts from x_face - h to x_face)
// dir = -1 -> pocket opens toward -X (cuts from x_face to x_face + h)
module mag_pocket_x(x_face, y, z, open_dir = 1, d = MAG_D, h = MAG_H) {
    translate([open_dir > 0 ? x_face - h : x_face - 0.1, y, z])
        rotate([0, 90, 0])
            cylinder(d = d, h = h + 0.15, $fn = 36);
}

// Tapered alignment pin protruding from x_face in direction dir (+1 or -1)
module align_pin_x(x_face, y, z, dir = 1, d = 4.2, len = 4.5) {
    translate([x_face, y, z])
        rotate([0, dir > 0 ? 90 : -90, 0])
            cylinder(d1 = d, d2 = d - 0.8, h = len, $fn = 24);
}

// Matching alignment socket opening toward open_dir (+1 or -1)
module align_socket_x(x_face, y, z, open_dir = 1, d = 4.2 + 2 * SNAP_TOL, len = 5.2) {
    translate([open_dir > 0 ? x_face - len : x_face - 0.1, y, z])
        rotate([0, 90, 0])
            cylinder(d = d, h = len + 0.15, $fn = 24);
}

// ============================================================================
// Shared Endcap Magnet & Pin Coordinates (placed in solid bosses/divider walls)
// ============================================================================
function pod_mag_coords() = [
    [7.5,             7.5],
    [CAV_DEP - 7.5,   7.5],
    [7.5,             CAV_FRONT_H - 7.5],
    [CAV_DEP - 7.5,   CAV_REAR_H  - 7.5]
];

// Placed along the solid internal divider wall (Y = 90.25) between cable & dongle bays
function pod_pin_coords() = [
    [90.25,  10.0],
    [90.25,  31.0]
];

// Cutouts on the outer left face of ANY left sleeve (at x = x_face) to mate with the Pod
module left_endwall_pod_interface(x_face) {
    for (pt = pod_mag_coords())
        mag_pocket_x(x_face, pt[0], pt[1], open_dir = -1);
    for (pt = pod_pin_coords())
        align_socket_x(x_face, pt[0], pt[1], open_dir = -1, len = 3.2);
}

// ============================================================================
// Shared Flush Magnetic Dongle + USB-C Cable Accessory Pod
// Occupies X in [x_mate - POD_LEN, x_mate] where x_mate meets the left sleeve!
// Prints flat on X = x_mate - POD_LEN (Z = 0) -> 100% support-free!
// Children(0) = 2D outer profile matching the parent design's exact silhouette!
// ============================================================================
module generic_accessory_pod(x_mate, wall = WALL_4) {
    x_outer = x_mate - POD_LEN;
    union() {
        difference() {
            // Solid outer shell matching parent profile
            extrude_x(x_outer, x_mate)
                children(0);

            // 1. Main coiled USB-C cable bay (Y in [15, 86], leaving solid wall for front magnets & divider)
            extrude_x(x_outer + POD_WALL, x_mate + 0.2)
                offset(r = 3.5) offset(r = -3.5)
                polygon(points = [
                    [15.0, 4.0],
                    [86.0, 4.0],
                    [86.0, CAV_FRONT_H + 1.5],
                    [15.0, CAV_FRONT_H - 5.0]
                ]);

            // 2. Dedicated 2.4 GHz USB-A dongle cradle (Y in [94.5, 110.5], snug fit)
            translate([x_outer + POD_WALL + 4.0, 94.5, 16.0])
                cube([POD_LEN, DONGLE_W, DONGLE_H]);
            // Finger-grab relief notch in front of dongle (stays strictly inside Y <= 110.5)
            translate([x_mate - 12.0, 94.5, 13.0])
                cube([13.0, DONGLE_W, DONGLE_H + 6.0]);

            // 3. Spare mini-slot below dongle (USB-A/C adapter or puller)
            translate([x_outer + POD_WALL + 4.0, 94.5, 4.0])
                cube([POD_LEN, 14.5, 9.0]);

            // 4. Hidden magnet pockets on mating face (x = x_mate, opening toward +X)
            for (pt = pod_mag_coords())
                mag_pocket_x(x_mate, pt[0], pt[1], open_dir = 1);

            // 5. Subtle thumbnail pry chamfer on bottom-center of mating seam
            translate([x_mate - 2.0, CAV_DEP * 0.5 - 9.0, -wall - 0.5])
                cube([2.5, 18.0, 2.2]);
        }

        // Integral alignment pins protruding +X from solid Y=90.25 divider wall
        for (pt = pod_pin_coords())
            align_pin_x(x_mate, pt[0], pt[1], dir = 1, d = 4.2, len = 2.8);
    }
}

// ============================================================================
// Print-Orientation Helpers (Closed Endwall Flat on Build Plate Z = 0)
// ============================================================================
// Stand Left Half vertically: x_min rests on Z = 0, part grows into +Z
module orient_left_for_print(x_min) {
    rotate([0, -90, 0])
        translate([-x_min, 0, 0])
            children();
}

// Stand Right Half vertically: x_max rests on Z = 0, part grows into +Z
module orient_right_for_print(x_max) {
    rotate([0, 90, 0])
        translate([-x_max, 0, 0])
            children();
}

// Ghost keyboard model for assembly preview renders only
module k2_keyboard_ghost() {
    color([0.16, 0.18, 0.22, 0.45])
    translate([CLR_XY, CLR_XY, CLR_BOT]) {
        extrude_x(0, KB_LEN)
            offset(r = 2.0) offset(r = -2.0)
            polygon(points = [
                [0, 0],
                [KB_DEP, 0],
                [KB_DEP, KB_CHASSIS_RH],
                [0, KB_CHASSIS_FH]
            ]);
        translate([5, 5, 0])
        extrude_x(0, KB_LEN - 10)
            polygon(points = [
                [0, KB_CHASSIS_FH],
                [KB_DEP - 10, KB_CHASSIS_RH],
                [KB_DEP - 10, KB_REAR_H],
                [0, KB_FRONT_H]
            ]);
    }
}
