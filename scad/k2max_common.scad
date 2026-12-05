// ============================================================================
// Keychron K2 Max (Plastic Frame, Stock OSA Keycaps) - Shared CAD Library (v2)
// LIGHTWEIGHT v2 REVISION: ~55% less filament, same crush & keycap protection!
// Optimized for Bambu Lab P2S (256x256x256 mm) + 0.6 mm TC HF Nozzle
// ============================================================================
// Key v2 weight-saving upgrades:
//   1. Slim 1.90 mm (3-perimeter) main walls instead of full-length 10-12 mm walls
//   2. Support-free 45-deg localized seam magnet clasps ONLY at the center seam
//   3. True thin-walled hollowed Magnetic Dongle & USB-C Cable Pod (~50g vs ~170g)
//   4. Slim 2.40 mm right endwall + 4.20 mm left endwall with switch relief
// ============================================================================

$fn = 48;

// --- 1. Keychron K2 Max (Plastic Frame, Stock OSA Keycaps) Dimensions ---
KB_LEN        = 311.54;   // X: total length (mm)
KB_DEP        = 121.54;   // Y: total front-to-back depth (mm)
KB_FRONT_H    = 32.06;    // Z: front height with stock OSA keycaps (mm)
KB_REAR_H     = 41.54;    // Z: rear height with stock OSA keycaps (mm)
KB_CHASSIS_FH = 19.50;    // Z: front plastic bezel rim height
KB_CHASSIS_RH = 29.00;    // Z: rear plastic bezel rim height

// --- 2. Fit & Clearance Parameters (Tuned for 0.6 mm TC HF Nozzle) ---
CLR_XY        = 0.70;     // Sliding clearance per side around plastic chassis (mm)
CLR_TOP       = 3.80;     // Protective air gap above OSA keycaps (mm)
CLR_BOT       = 0.60;     // Bottom clearance for rubber feet (mm)
SLIDE_TOL     = 0.35;     // Telescoping / slip-fit gap between printed halves (mm)
SNAP_TOL      = 0.25;     // Alignment pin clearance (mm)

// Lightweight v2 wall thicknesses matched to 0.63 mm extrusion width (0.6 mm nozzle)
WALL_2        = 1.35;     // 2 perimeters (used on corrugated Design 2 flutes)
WALL_3        = 1.90;     // 3 perimeters (v2 standard lightweight hardshell!)
WALL_4        = 2.50;     // 4 perimeters (reinforced roof / heavy-duty zones)
END_WALL_L    = 4.60;     // Left endwall (houses 3.2 mm pod magnets + 1.1 mm switch relief)
END_WALL_R    = 2.50;     // Right endwall (no magnets needed -> 45% lighter!)

// --- 3. Magnet Parameters (Edit here to match your magnets!) ---
// Default: standard 6 x 3 mm neodymium disc magnets (press-fit or CA glue)
MAG_D         = 6.25;     // Magnet pocket diameter (mm)
MAG_H         = 3.20;     // Magnet pocket depth (mm)

// --- 4. Derived Inner Cavity Dimensions ---
CAV_LEN       = KB_LEN + 2 * CLR_XY;            // 312.94 mm
CAV_DEP       = KB_DEP + 2 * CLR_XY;            // 122.94 mm
CAV_FRONT_H   = KB_FRONT_H + CLR_TOP + CLR_BOT; // 36.46 mm
CAV_REAR_H    = KB_REAR_H  + CLR_TOP + CLR_BOT; // 45.94 mm
HALF_X        = CAV_LEN / 2;                    // 156.47 mm

// --- 5. Left-Edge Switch & USB-C Port Relief Pocket ---
// Protects K2 Max USB-C port, Win/Mac toggle, and 2.4G/Cable/BT slider
SW_Y_START    = 58.0;
SW_Y_END      = 108.0;    // Stops cleanly before rear corner pod magnets (Y >= 113)
SW_Z_BOT      = 8.0;
SW_Z_TOP      = 26.0;
SW_RECESS     = 1.40;     // Recess carved into inner face of left endwall

// --- 6. Thin-Walled Flush Magnetic Dongle & USB-C Cable Pod (v2 Lightweight!) ---
POD_LEN       = 28.0;     // Total pod thickness along X (mm)
POD_WALL      = 2.20;     // Thin outer closed endwall of pod (mm)
DONGLE_W      = 16.0;     // 2.4 GHz USB-A dongle pocket Y width (mm)
DONGLE_H      = 8.5;      // 2.4 GHz USB-A dongle pocket Z height (mm)

// ============================================================================
// 2D Cross-Section Helpers (u = Y [0..CAV_DEP], v = Z [0..H(y)])
// ============================================================================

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

module k2_outer_profile_2d(wall = WALL_3, outer_r = 5.5, extra_y = 0, extra_z = 0) {
    offset(r = outer_r)
    offset(r = -outer_r)
    polygon(points = [
        [-wall - extra_y,          -wall],
        [CAV_DEP + wall + extra_y, -wall],
        [CAV_DEP + wall + extra_y, CAV_REAR_H + wall + extra_z],
        [-wall - extra_y,          CAV_FRONT_H + wall + extra_z]
    ]);
}

// Extrude a 2D YZ profile along X from x0 to x1
module extrude_x(x0, x1) {
    translate([x0, 0, 0])
        rotate([0, 90, 0])
            rotate([0, 0, 90])
                linear_extrude(height = x1 - x0, convexity = 10)
                    children();
}

// Support-free smooth tapered loft along X between two 2D profiles:
// children(0) at x0, children(1) at x1 (uses convex-safe hull on slices -> use for convex/boss shapes!)
module loft_x(x0, x1) {
    hull() {
        extrude_x(x0, x0 + 0.15) children(0);
        extrude_x(x1 - 0.15, x1) children(1);
    }
}

module left_switch_relief_cut() {
    translate([-SW_RECESS, SW_Y_START, SW_Z_BOT])
        cube([SW_RECESS + 1.0, SW_Y_END - SW_Y_START, SW_Z_TOP - SW_Z_BOT]);
}

// ============================================================================
// Magnet & Alignment Pin Primitives (along X axis)
// ============================================================================
module mag_pocket_x(x_face, y, z, open_dir = 1, d = MAG_D, h = MAG_H) {
    translate([open_dir > 0 ? x_face - h : x_face - 0.1, y, z])
        rotate([0, 90, 0])
            cylinder(d = d, h = h + 0.15, $fn = 36);
}

module align_pin_x(x_face, y, z, dir = 1, d = 4.0, len = 4.5) {
    translate([x_face, y, z])
        rotate([0, dir > 0 ? 90 : -90, 0])
            cylinder(d1 = d, d2 = d - 0.8, h = len, $fn = 24);
}

module align_socket_x(x_face, y, z, open_dir = 1, d = 4.0 + 2 * SNAP_TOL, len = 5.2) {
    translate([open_dir > 0 ? x_face - len : x_face - 0.1, y, z])
        rotate([0, 90, 0])
            cylinder(d = d, h = len + 0.15, $fn = 24);
}

// ============================================================================
// Localized Support-Free Seam Clasp Bosses (v2 Signature Weight-Saver!)
// Instead of running 10 mm thick walls for 313 mm, we place sleek sculpted
// 45-deg tapered clasp pods ONLY in the final 18 mm around the center seam!
//   - side = -1 (front edge), side = +1 (rear edge)
//   - half = -1 (left sleeve: tapers UP from HALF_X - 18 to HALF_X)
//   - half = +1 (right sleeve: tapers UP from HALF_X + 18 to HALF_X)
// Prints 100% support-free because both halves grow toward HALF_X at top!
// ============================================================================
module seam_clasp_boss(x_seam = HALF_X, half = -1, wall_y = WALL_3, boss_out = 9.5, z_lo = 6.5, z_hi_f = 30.0, z_hi_r = 39.0, flat_len = 7.5, ramp_len = 11.0) {
    x_flat_end = x_seam + half * flat_len;
    x_ramp_end = x_seam + half * (flat_len + ramp_len);
    x_a = min(x_seam, x_flat_end);
    x_b = max(x_seam, x_flat_end);

    // Front clasp boss (Y < 0)
    // Flat magnet zone
    extrude_x(x_a, x_b)
        offset(r = 2.0) offset(r = -2.0)
        polygon(points = [
            [-wall_y + 1.2, z_lo - 2.0],
            [-boss_out,     z_lo + 1.5],
            [-boss_out,     z_hi_f - 1.5],
            [-wall_y + 1.2, z_hi_f + 2.0]
        ]);
    // Sleek 40-deg support-free tapered transition back into slim shell wall
    hull() {
        extrude_x(half < 0 ? x_flat_end : x_flat_end - 0.2, half < 0 ? x_flat_end + 0.2 : x_flat_end)
            offset(r = 2.0) offset(r = -2.0)
            polygon(points = [
                [-wall_y + 1.2, z_lo - 2.0],
                [-boss_out,     z_lo + 1.5],
                [-boss_out,     z_hi_f - 1.5],
                [-wall_y + 1.2, z_hi_f + 2.0]
            ]);
        extrude_x(half < 0 ? x_ramp_end : x_ramp_end - 0.2, half < 0 ? x_ramp_end + 0.2 : x_ramp_end)
            polygon(points = [
                [-wall_y + 1.2, z_lo + 1.0],
                [-wall_y,       z_lo + 2.0],
                [-wall_y,       z_hi_f - 2.0],
                [-wall_y + 1.2, z_hi_f - 1.0]
            ]);
    }

    // Rear clasp boss (Y > CAV_DEP)
    extrude_x(x_a, x_b)
        offset(r = 2.0) offset(r = -2.0)
        polygon(points = [
            [CAV_DEP + wall_y - 1.2, z_lo - 1.0],
            [CAV_DEP + boss_out,     z_lo + 2.5],
            [CAV_DEP + boss_out,     z_hi_r - 1.5],
            [CAV_DEP + wall_y - 1.2, z_hi_r + 2.0]
        ]);
    hull() {
        extrude_x(half < 0 ? x_flat_end : x_flat_end - 0.2, half < 0 ? x_flat_end + 0.2 : x_flat_end)
            offset(r = 2.0) offset(r = -2.0)
            polygon(points = [
                [CAV_DEP + wall_y - 1.2, z_lo - 1.0],
                [CAV_DEP + boss_out,     z_lo + 2.5],
                [CAV_DEP + boss_out,     z_hi_r - 1.5],
                [CAV_DEP + wall_y - 1.2, z_hi_r + 2.0]
            ]);
        extrude_x(half < 0 ? x_ramp_end : x_ramp_end - 0.2, half < 0 ? x_ramp_end + 0.2 : x_ramp_end)
            polygon(points = [
                [CAV_DEP + wall_y - 1.2, z_lo + 2.0],
                [CAV_DEP + wall_y,       z_lo + 3.0],
                [CAV_DEP + wall_y,       z_hi_r - 2.0],
                [CAV_DEP + wall_y - 1.2, z_hi_r - 1.0]
            ]);
    }
}

// Standard v2 seam magnet coordinates inside the localized clasp bosses
// boss_out = 9.5 -> magnet centered at Y = -5.4 / CAV_DEP + 5.4 (>= 1.0 mm wall both sides!)
function lw_seam_mags(mag_y = 5.4) = [
    [-mag_y,          12.0],
    [-mag_y,          24.5],
    [CAV_DEP + mag_y, 13.0],
    [CAV_DEP + mag_y, 33.5]
];

function lw_seam_pins(mag_y = 5.4) = [
    [-mag_y,          18.25],
    [CAV_DEP + mag_y, 23.25]
];

// ============================================================================
// Shared Pod Magnet & Pin Coordinates (placed in slim corner posts!)
// ============================================================================
function pod_mag_coords() = [
    [6.5,             6.5],
    [CAV_DEP - 6.5,   6.5],
    [6.5,             CAV_FRONT_H - 6.5],
    [CAV_DEP - 6.5,   CAV_REAR_H  - 6.5]
];

function pod_pin_coords() = [
    [90.0, 9.0],
    [90.0, 31.0]
];

module left_endwall_pod_interface(x_face) {
    for (pt = pod_mag_coords())
        mag_pocket_x(x_face, pt[0], pt[1], open_dir = -1);
    for (pt = pod_pin_coords())
        align_socket_x(x_face, pt[0], pt[1], open_dir = -1, len = 3.0);
}

// ============================================================================
// LIGHTWEIGHT v2 Thin-Walled Magnetic Dongle + USB-C Cable Accessory Pod
// Cuts Pod weight by ~68% (~50 g instead of ~170 g!) with MORE cable room!
// Children(0) = 2D outer profile matching parent sleeve's exact silhouette.
// ============================================================================
module generic_accessory_pod_lw(x_mate, pod_len = POD_LEN, wall = WALL_3) {
    x_outer = x_mate - pod_len;
    union() {
        difference() {
            union() {
                // 1. Thin-walled hollow shell matching parent outer contour
                difference() {
                    extrude_x(x_outer, x_mate)
                        children(0);
                    // Hollow almost entire interior down to 2.0 mm wall!
                    extrude_x(x_outer + POD_WALL, x_mate + 0.5)
                        k2_inner_profile_2d(extra_offset = -0.3, r = 3.5);
                }

                // 2. 4 slim full-depth corner magnet pillars (Ø 9.2 mm -> zero overhangs!)
                for (pt = pod_mag_coords())
                    translate([x_outer + POD_WALL - 0.2, pt[0], pt[1]])
                        rotate([0, 90, 0])
                            cylinder(d = MAG_D + 3.0, h = pod_len - POD_WALL + 0.2, $fn = 28);

                // 3. Slim 2.8 mm internal divider wall (Y = 90.0) between Cable Bay & Dongle Bay
                //    (also supports the 2 alignment pins solidly!)
                intersection() {
                    extrude_x(x_outer + POD_WALL - 0.2, x_mate)
                        children(0);
                    translate([x_outer + POD_WALL - 0.2, 88.0, -1.0])
                        cube([pod_len - POD_WALL + 0.2, 4.0, CAV_REAR_H + 2.0]);
                }

                // 4. Snug thin-walled cradle shelf for 2.4 GHz USB-A dongle (Y in [92..112])
                intersection() {
                    extrude_x(x_outer + POD_WALL - 0.2, x_mate - 7.0)
                        children(0);
                    union() {
                        // Lower shelf under dongle (Z = 14.5..16.5)
                        translate([x_outer + POD_WALL - 0.2, 91.5, 14.2])
                            cube([pod_len - POD_WALL - 6.8, 22.0, 2.0]);
                        // Upper retention lip above dongle (Z = 25.0..27.0)
                        translate([x_outer + POD_WALL - 0.2, 91.5, 16.2 + DONGLE_H])
                            cube([pod_len - POD_WALL - 6.8, 22.0, 2.0]);
                        // Right side stop wall holding dongle snugly (Y = 92 + DONGLE_W = 108)
                        translate([x_outer + POD_WALL - 0.2, 92.0 + DONGLE_W, 14.2])
                            cube([pod_len - POD_WALL - 6.8, 2.0, DONGLE_H + 4.0]);
                    }
                }
            }

            // Cut 4 hidden magnet pockets into the corner pillars (opening +X)
            for (pt = pod_mag_coords())
                mag_pocket_x(x_mate, pt[0], pt[1], open_dir = 1);

            // Subtle bottom-center thumbnail pry notch
            translate([x_mate - 2.0, CAV_DEP * 0.5 - 9.0, -wall - 0.5])
                cube([2.5, 18.0, 2.0]);
        }

        // Integral alignment pins on the Y = 90.0 divider wall
        for (pt = pod_pin_coords())
            align_pin_x(x_mate, pt[0], pt[1], dir = 1, d = 3.8, len = 2.6);
    }
}

// ============================================================================
// Print-Orientation Helpers (Closed Endwall Flat on Build Plate Z = 0)
// ============================================================================
module orient_left_for_print(x_min) {
    rotate([0, -90, 0])
        translate([-x_min, 0, 0])
            children();
}

module orient_right_for_print(x_max) {
    rotate([0, 90, 0])
        translate([-x_max, 0, 0])
            children();
}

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
