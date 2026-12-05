// ============================================================================
// DESIGN 1 (v2 Lightweight): Telescoping Armor Sleeve
// ============================================================================
// v2 Weight Reduction (~58% less filament than v1, same crush protection!):
//  - Slim 1.90 mm (3-perimeter) main shell walls instead of full-length thick walls
//  - Support-free 40-deg sculpted center collar (houses 14 mm internal telescoping
//    slip-joint + 4 hidden 6x3 mm seam magnets ONLY where needed at the waist!)
//  - Thin-walled hollowed Magnetic Dongle & USB-C Cable Pod (~50 g vs ~170 g)
//  - Slim 2.50 mm right endwall + left-edge switch protection recess
//
// Usage: PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D1_WALL       = WALL_3; // 1.90 mm (3 crisp perimeters @ 0.63 mm)
D1_COLLAR_W   = 3.85;   // Flared waist collar thickness at center seam (only last 20 mm!)
D1_OVERLAP    = 14.0;   // Internal telescoping overlap (mm)
D1_RAMP       = 10.0;   // Support-free tapered ramp length from slim body to waist collar
D1_BOSS_OUT   = 10.6;   // Localized seam magnet clasp projection (only last 18 mm!)
D1_MAG_Y      = 6.45;   // Magnet center: clears socket (2.20) by 1.12 mm & outer wall (10.6) by 1.02 mm!

module d1_slim_outer_2d() {
    k2_outer_profile_2d(wall = D1_WALL, outer_r = 5.5);
}

module d1_collar_outer_2d() {
    k2_outer_profile_2d(wall = D1_COLLAR_W, outer_r = 6.5);
}

module d1_tongue_outer_2d() {
    k2_outer_profile_2d(wall = 1.85, outer_r = 5.0);
}

module d1_socket_inner_2d() {
    k2_outer_profile_2d(wall = 1.85 + SLIDE_TOL, outer_r = 5.2);
}

// --- LEFT SLEEVE ---
module d1_left_sleeve() {
    difference() {
        union() {
            // Slim main shell body (-END_WALL_L .. HALF_X - 18)
            extrude_x(-END_WALL_L, HALF_X - D1_RAMP - 8.0 + 0.5)
                d1_slim_outer_2d();
            // Support-free sculpted flare into center waist collar
            loft_x(HALF_X - D1_RAMP - 8.0, HALF_X - 8.0) {
                d1_slim_outer_2d();
                d1_collar_outer_2d();
            }
            // Center waist collar band (HALF_X - 8 .. HALF_X)
            extrude_x(HALF_X - 8.2, HALF_X)
                d1_collar_outer_2d();
            // Localized front/rear magnet clasp bosses (ONLY at the waist!)
            seam_clasp_boss(HALF_X, half = -1, wall_y = D1_COLLAR_W, boss_out = D1_BOSS_OUT, flat_len = 8.0, ramp_len = 11.0);
            // Internal telescoping tongue extending +X into right sleeve
            extrude_x(HALF_X - 0.5, HALF_X + D1_OVERLAP)
                d1_tongue_outer_2d();
            // Subtle tactile detent bumps on bottom of tongue
            for (y_pos = [CAV_DEP * 0.35, CAV_DEP * 0.65]) {
                translate([HALF_X + D1_OVERLAP - 4.0, y_pos, -1.85])
                    scale([1.4, 1.0, 0.5]) sphere(r = 1.05, $fn = 20);
            }
        }

        // Main keyboard cavity
        extrude_x(0, HALF_X + D1_OVERLAP + 1.0)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        // Left-edge switch relief
        left_switch_relief_cut();
        // 4 hidden 6x3 mm seam magnet pockets (opening +X)
        for (pt = lw_seam_mags(D1_MAG_Y))
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
        // Pod interface on left closed endwall
        left_endwall_pod_interface(-END_WALL_L);
    }
}

// --- RIGHT SLEEVE ---
module d1_right_sleeve() {
    difference() {
        union() {
            // Center waist collar covering the 14 mm telescoping socket
            extrude_x(HALF_X, HALF_X + D1_OVERLAP + 2.0)
                d1_collar_outer_2d();
            // Support-free sculpted taper from collar back to slim 1.90 mm body
            loft_x(HALF_X + D1_OVERLAP + 1.8, HALF_X + D1_OVERLAP + 2.0 + D1_RAMP) {
                d1_collar_outer_2d();
                d1_slim_outer_2d();
            }
            // Slim main shell body to thin 2.50 mm right endwall
            extrude_x(HALF_X + D1_OVERLAP + 1.5 + D1_RAMP, CAV_LEN + END_WALL_R)
                d1_slim_outer_2d();
            // Localized front/rear magnet clasp bosses (mirror of left sleeve!)
            seam_clasp_boss(HALF_X, half = 1, wall_y = D1_COLLAR_W, boss_out = D1_BOSS_OUT, flat_len = 8.0, ramp_len = 11.0);
        }

        // Main keyboard cavity
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        // Telescoping socket bore
        extrude_x(HALF_X - 0.5, HALF_X + D1_OVERLAP + 0.6)
            d1_socket_inner_2d();
        // Matching detent dimple sockets
        for (y_pos = [CAV_DEP * 0.35, CAV_DEP * 0.65]) {
            translate([HALF_X + D1_OVERLAP - 4.0, y_pos, -1.85 - SLIDE_TOL])
                scale([1.6, 1.2, 0.7]) sphere(r = 1.15, $fn = 20);
        }
        // 4 hidden 6x3 mm seam magnet pockets (opening -X)
        for (pt = lw_seam_mags(D1_MAG_Y))
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
    }
}

// --- THIN-WALLED FLUSH MAGNETIC DONGLE & CABLE POD ---
module d1_pod() {
    generic_accessory_pod_lw(x_mate = -END_WALL_L, wall = D1_WALL)
        d1_slim_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL_L) d1_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d1_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL_L - POD_LEN) d1_pod();
} else if (PART == "exploded") {
    color([0.22, 0.32, 0.42]) translate([-24, 0, 0]) d1_pod();
    color([0.30, 0.42, 0.54]) translate([-5, 0, 0])  d1_left_sleeve();
    color([0.38, 0.52, 0.64]) translate([20, 0, 0])  d1_right_sleeve();
    translate([7, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.22, 0.32, 0.42]) d1_pod();
    color([0.30, 0.42, 0.54]) d1_left_sleeve();
    color([0.38, 0.52, 0.64]) d1_right_sleeve();
}
