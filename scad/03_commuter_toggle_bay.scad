// ============================================================================
// DESIGN 3 (v2 Lightweight): Rugged Commuter + Flush Recessed Bow-Tie Locks
// ============================================================================
// v2 Weight Reduction (~55% less filament than v1, still backpack-drop-proof!):
//  - Slim 2.40 mm (4-perimeter) chamfered industrial shell along main body
//  - Sculpted 40-deg armor waist band ONLY around the center seam (houses the
//    2 flush bow-tie PETG lock keys + 4 hidden 6x3 mm seam magnets + lap joint!)
//  - Thin-walled hollowed 38 mm Commuter Pod (cable + dongle + puller slot, ~65 g)
//  - Prints 100% support-free on Bambu Lab P2S (0.6 mm HF nozzle)
//
// Usage: PART = "assembly" | "exploded" | "left" | "right" | "pod" | "locks"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D3_WALL       = 2.40;   // Slim rugged 4-perimeter shell along main body
D3_COLLAR_W   = 3.60;   // Localized waist collar top/bottom thickness
D3_WAIST_SIDE = 10.60;  // Localized armor waist side thickness (ONLY around center seam!)
D3_CHAMFER    = 5.50;
D3_LAP_LEN    = 7.00;
D3_POD_LEN    = 38.0;   // Oversized commuter pod (thin-walled!)
D3_WAIST_FLAT = 15.5;   // Half-length of flat waist armor (31 mm total -> fits 26 mm flush lock!)
D3_WAIST_RAMP = 10.0;   // Support-free 40-deg ramp back to slim shell

LOCK_LEN      = 26.0;   // Total X span straddling HALF_X (13 mm into each half)
LOCK_H        = 12.0;   // Z height of flush lock bar
LOCK_D        = 3.40;   // Y recess depth
LOCK_TAB_X    = 5.5;

// Slim faceted outer 2D profile (main body & commuter pod)
module d3_slim_outer_2d() {
    y0 = -D3_WALL;
    y1 = CAV_DEP + D3_WALL;
    z0 = -D3_WALL;
    zf = CAV_FRONT_H + D3_WALL;
    zr = CAV_REAR_H  + D3_WALL;
    c  = D3_CHAMFER;
    polygon(points = [
        [y0 + c, z0], [y1 - c, z0], [y1, z0 + c], [y1, zr - c],
        [y1 - c, zr], [y0 + c, zf], [y0, zf - c], [y0, z0 + c]
    ]);
}

// Sculpted armor waist 2D profile (ONLY for +/- 15.5 mm around center seam!)
module d3_waist_outer_2d() {
    y0 = -D3_WAIST_SIDE;
    y1 = CAV_DEP + D3_WAIST_SIDE;
    z0 = -D3_COLLAR_W;
    zf = CAV_FRONT_H + D3_COLLAR_W;
    zr = CAV_REAR_H  + D3_COLLAR_W;
    c  = D3_CHAMFER + 1.5;
    polygon(points = [
        [y0 + c, z0], [y1 - c, z0], [y1, z0 + c], [y1, zr - c],
        [y1 - c, zr], [y0 + c, zf], [y0, zf - c], [y0, z0 + c]
    ]);
}

function d3_seam_mags() = [
    [-6.20,          8.5],
    [-6.20,          CAV_FRONT_H - 7.5],
    [CAV_DEP + 6.20, 9.5],
    [CAV_DEP + 6.20, CAV_REAR_H - 8.5]
];

module d3_lock_pocket(side = -1) {
    yc = side < 0 ? -D3_WAIST_SIDE : CAV_DEP + D3_WAIST_SIDE;
    zc = side < 0 ? CAV_FRONT_H * 0.50 : CAV_REAR_H * 0.50;
    tol = 0.25;
    translate([HALF_X, yc, zc])
        rotate([side < 0 ? -90 : 90, 0, 0])
            translate([0, 0, -0.2])
            linear_extrude(height = LOCK_D + 0.2, convexity = 6)
                polygon(points = [
                    [-LOCK_LEN/2 - tol, -LOCK_H/2 - tol],
                    [-LOCK_TAB_X - tol, -LOCK_H/2 - tol],
                    [-LOCK_TAB_X/2 - tol, -LOCK_H/2 + 2.5 - tol],
                    [ LOCK_TAB_X/2 + tol, -LOCK_H/2 + 2.5 - tol],
                    [ LOCK_TAB_X + tol, -LOCK_H/2 - tol],
                    [ LOCK_LEN/2 + tol, -LOCK_H/2 - tol],
                    [ LOCK_LEN/2 + tol,  LOCK_H/2 + tol],
                    [ LOCK_TAB_X + tol,  LOCK_H/2 + tol],
                    [ LOCK_TAB_X/2 + tol,  LOCK_H/2 - 2.5 + tol],
                    [-LOCK_TAB_X/2 - tol,  LOCK_H/2 - 2.5 + tol],
                    [-LOCK_TAB_X - tol,  LOCK_H/2 + tol],
                    [-LOCK_LEN/2 - tol,  LOCK_H/2 + tol]
                ]);
    translate([HALF_X, side < 0 ? yc + LOCK_D - 0.1 : yc - LOCK_D - MAG_H + 0.1, zc])
        rotate([-90, 0, 0])
            cylinder(d = MAG_D, h = MAG_H + 0.2, $fn = 32);
}

module d3_lock_key() {
    difference() {
        linear_extrude(height = LOCK_D - 0.15, convexity = 6)
            offset(r = 0.7) offset(r = -0.7)
            polygon(points = [
                [-LOCK_LEN/2, -LOCK_H/2],
                [-LOCK_TAB_X, -LOCK_H/2],
                [-LOCK_TAB_X/2, -LOCK_H/2 + 2.5],
                [ LOCK_TAB_X/2, -LOCK_H/2 + 2.5],
                [ LOCK_TAB_X, -LOCK_H/2],
                [ LOCK_LEN/2, -LOCK_H/2],
                [ LOCK_LEN/2,  LOCK_H/2],
                [ LOCK_TAB_X,  LOCK_H/2],
                [ LOCK_TAB_X/2,  LOCK_H/2 - 2.5],
                [-LOCK_TAB_X/2,  LOCK_H/2 - 2.5],
                [-LOCK_TAB_X,  LOCK_H/2],
                [-LOCK_LEN/2,  LOCK_H/2]
            ]);
        for (gx = [-4.5, 0, 4.5])
            translate([gx - 0.65, -LOCK_H * 0.28, LOCK_D - 0.9])
                cube([1.3, LOCK_H * 0.56, 1.0]);
        translate([0, 0, -0.1])
            cylinder(d = MAG_D, h = min(MAG_H, LOCK_D - 1.1), $fn = 32);
    }
}

module d3_lap_tongue_2d() {
    difference() {
        k2_inner_profile_2d(extra_offset = 1.4, r = 3.5);
        k2_inner_profile_2d(extra_offset = 0,   r = 3.5);
    }
}
module d3_lap_groove_2d() {
    k2_inner_profile_2d(extra_offset = 1.4 + SLIDE_TOL, r = 3.5);
}

// --- LEFT SLEEVE ---
module d3_left_sleeve() {
    difference() {
        union() {
            // Slim beveled main body
            extrude_x(-END_WALL_L, HALF_X - D3_WAIST_FLAT - D3_WAIST_RAMP + 0.5)
                d3_slim_outer_2d();
            // Support-free sculpted flare into armor waist
            loft_x(HALF_X - D3_WAIST_FLAT - D3_WAIST_RAMP, HALF_X - D3_WAIST_FLAT) {
                d3_slim_outer_2d();
                d3_waist_outer_2d();
            }
            // Armor waist band
            extrude_x(HALF_X - D3_WAIST_FLAT - 0.2, HALF_X)
                d3_waist_outer_2d();
            // Lap-joint dust-seal tongue
            extrude_x(HALF_X - 0.5, HALF_X + D3_LAP_LEN)
                d3_lap_tongue_2d();
        }
        extrude_x(0, HALF_X + D3_LAP_LEN + 1.0)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        left_switch_relief_cut();
        for (pt = d3_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
        d3_lock_pocket(-1);
        d3_lock_pocket( 1);
        left_endwall_pod_interface(-END_WALL_L);
    }
}

// --- RIGHT SLEEVE ---
module d3_right_sleeve() {
    difference() {
        union() {
            extrude_x(HALF_X, HALF_X + D3_WAIST_FLAT + 0.2)
                d3_waist_outer_2d();
            loft_x(HALF_X + D3_WAIST_FLAT, HALF_X + D3_WAIST_FLAT + D3_WAIST_RAMP) {
                d3_waist_outer_2d();
                d3_slim_outer_2d();
            }
            extrude_x(HALF_X + D3_WAIST_FLAT + D3_WAIST_RAMP - 0.5, CAV_LEN + END_WALL_R)
                d3_slim_outer_2d();
        }
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        extrude_x(HALF_X - 0.5, HALF_X + D3_LAP_LEN + 0.6)
            d3_lap_groove_2d();
        for (pt = d3_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        d3_lock_pocket(-1);
        d3_lock_pocket( 1);
    }
}

// --- THIN-WALLED OVERSIZED 38 mm COMMUTER POD (Cable + Dongle + Puller Divider) ---
module d3_commuter_pod() {
    x_mate = -END_WALL_L;
    x_outer = x_mate - D3_POD_LEN;
    union() {
        generic_accessory_pod_lw(x_mate = x_mate, pod_len = D3_POD_LEN, wall = D3_WALL)
            d3_slim_outer_2d();
        // Extra thin 1.8 mm puller/adapter sub-divider at Y = 79.0
        intersection() {
            extrude_x(x_outer + POD_WALL - 0.2, x_mate - 4.0)
                d3_slim_outer_2d();
            translate([x_outer + POD_WALL - 0.2, 78.0, -1.0])
                cube([D3_POD_LEN - POD_WALL - 3.8, 1.8, CAV_REAR_H]);
        }
    }
}

module d3_locks_assembled() {
    translate([HALF_X, -D3_WAIST_SIDE + LOCK_D - 0.1, CAV_FRONT_H * 0.50])
        rotate([90, 0, 0]) d3_lock_key();
    translate([HALF_X, CAV_DEP + D3_WAIST_SIDE - LOCK_D + 0.1, CAV_REAR_H * 0.50])
        rotate([-90, 0, 0]) d3_lock_key();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL_L) d3_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d3_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL_L - D3_POD_LEN) d3_commuter_pod();
} else if (PART == "locks") {
    translate([0, -10, 0]) d3_lock_key();
    translate([0,  10, 0]) d3_lock_key();
} else if (PART == "exploded") {
    color([0.26, 0.30, 0.28]) translate([-26, 0, 0]) d3_commuter_pod();
    color([0.33, 0.38, 0.35]) translate([-5, 0, 0])  d3_left_sleeve();
    color([0.41, 0.47, 0.43]) translate([20, 0, 0])  d3_right_sleeve();
    color([0.82, 0.42, 0.18]) {
        translate([HALF_X + 7, -D3_WAIST_SIDE - 10, CAV_FRONT_H * 0.50])
            rotate([90, 0, 0]) d3_lock_key();
        translate([HALF_X + 7, CAV_DEP + D3_WAIST_SIDE + 10, CAV_REAR_H * 0.50])
            rotate([-90, 0, 0]) d3_lock_key();
    }
    translate([7, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.26, 0.30, 0.28]) d3_commuter_pod();
    color([0.33, 0.38, 0.35]) d3_left_sleeve();
    color([0.41, 0.47, 0.43]) d3_right_sleeve();
    color([0.82, 0.42, 0.18]) d3_locks_assembled();
}
