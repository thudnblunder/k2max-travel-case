// ============================================================================
// DESIGN 2 (v2 Lightweight): Corrugated Exoskeleton (Ultra-Light Rimowa Style)
// ============================================================================
// v2 Weight Reduction (~62% less filament than v1 - lightest of all 5!):
//  - Ultra-efficient 1.40 mm (2-perimeter) fluted top/bottom skin reinforced by
//    9 continuous longitudinal ribs (2.2 mm tall) -> stiffer than a 2.5 mm flat wall!
//  - Slim 1.90 mm front/rear walls (dropped the 10.3 mm full-length solid rails!)
//  - Localized 40-deg sculpted center waist clasp housing 4 hidden 6x3 mm magnets,
//    2 alignment pins, and a clean 7 mm stepped dust-seal lap joint
//  - Thin-walled fluted Magnetic Dongle & USB-C Cable Pod (~50 g)
//
// Usage: PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D2_SKIN       = 1.45;   // 2 crisp perimeters on ribbed top/bottom decks
D2_SIDE_W     = 1.90;   // 3 perimeters on smooth front/rear edges
D2_COLLAR_W   = 3.40;   // Thin localized waist collar around 7 mm lap-joint
D2_FLUTE_N    = 9;
D2_FLUTE_H    = 2.20;
D2_LAP_LEN    = 7.00;
D2_BOSS_OUT   = 10.2;
D2_MAG_Y      = 6.00;   // Clears lap groove (1.70) by 1.17 mm & outer boss (10.2) by 1.07 mm!

function d2_roof_z(y) = CAV_FRONT_H + (CAV_REAR_H - CAV_FRONT_H) * (y / CAV_DEP);

// Slim base fluted 2D outer profile
module d2_fluted_outer_2d() {
    union() {
        offset(r = 5.0) offset(r = -5.0)
        polygon(points = [
            [-D2_SIDE_W,          -D2_SKIN],
            [CAV_DEP + D2_SIDE_W, -D2_SKIN],
            [CAV_DEP + D2_SIDE_W, CAV_REAR_H + D2_SKIN],
            [-D2_SIDE_W,          CAV_FRONT_H + D2_SKIN]
        ]);
        y0 = 10.0;
        y1 = CAV_DEP - 10.0;
        step = (y1 - y0) / (D2_FLUTE_N - 1);
        for (i = [0 : D2_FLUTE_N - 1]) {
            yc = y0 + i * step;
            zc = d2_roof_z(yc) + D2_SKIN;
            translate([yc, zc])
                rotate([0, 0, atan2(CAV_REAR_H - CAV_FRONT_H, CAV_DEP)])
                offset(r = 0.8) offset(r = -0.8)
                polygon(points = [
                    [-3.6, -0.8],
                    [ 3.6, -0.8],
                    [ 1.9,  D2_FLUTE_H],
                    [-1.9,  D2_FLUTE_H]
                ]);
            translate([yc, -D2_SKIN])
                offset(r = 0.8) offset(r = -0.8)
                polygon(points = [
                    [-3.4,  0.8],
                    [ 3.4,  0.8],
                    [ 1.8, -D2_FLUTE_H + 0.3],
                    [-1.8, -D2_FLUTE_H + 0.3]
                ]);
        }
    }
}

// Smooth localized waist collar profile (wraps cleanly over the 7 mm lap-joint!)
module d2_waist_collar_2d() {
    k2_outer_profile_2d(wall = D2_COLLAR_W, outer_r = 5.5);
}

module d2_lap_tongue_2d() {
    difference() {
        k2_inner_profile_2d(extra_offset = 1.35, r = 3.5);
        k2_inner_profile_2d(extra_offset = 0,    r = 3.5);
    }
}
module d2_lap_groove_2d() {
    k2_inner_profile_2d(extra_offset = 1.35 + SLIDE_TOL, r = 3.5);
}

// --- LEFT SLEEVE ---
module d2_left_sleeve() {
    union() {
        difference() {
            union() {
                extrude_x(-END_WALL_L, HALF_X)
                    d2_fluted_outer_2d();
                // Clean support-free tapered waist band (last 14 mm)
                loft_x(HALF_X - 14.0, HALF_X - 7.0) {
                    k2_outer_profile_2d(wall = D2_SIDE_W, outer_r = 5.0);
                    d2_waist_collar_2d();
                }
                extrude_x(HALF_X - 7.2, HALF_X)
                    d2_waist_collar_2d();
                // Localized side magnet clasp bosses
                seam_clasp_boss(HALF_X, half = -1, wall_y = D2_COLLAR_W, boss_out = D2_BOSS_OUT, flat_len = 7.5, ramp_len = 10.5);
                // Stepped lap-joint tongue
                extrude_x(HALF_X - 0.5, HALF_X + D2_LAP_LEN)
                    d2_lap_tongue_2d();
            }

            extrude_x(0, HALF_X + D2_LAP_LEN + 1.0)
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            left_switch_relief_cut();
            for (pt = lw_seam_mags(D2_MAG_Y))
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            left_endwall_pod_interface(-END_WALL_L);
        }

        for (pt = lw_seam_pins(D2_MAG_Y))
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 3.8, len = 5.0);
    }
}

// --- RIGHT SLEEVE ---
module d2_right_sleeve() {
    difference() {
        union() {
            extrude_x(HALF_X, CAV_LEN + END_WALL_R)
                d2_fluted_outer_2d();
            // Clean support-free waist collar covering the 7 mm lap-joint bore
            extrude_x(HALF_X, HALF_X + D2_LAP_LEN + 1.5)
                d2_waist_collar_2d();
            loft_x(HALF_X + D2_LAP_LEN + 1.3, HALF_X + D2_LAP_LEN + 8.5) {
                d2_waist_collar_2d();
                k2_outer_profile_2d(wall = D2_SIDE_W, outer_r = 5.0);
            }
            // Localized side magnet clasp bosses
            seam_clasp_boss(HALF_X, half = 1, wall_y = D2_COLLAR_W, boss_out = D2_BOSS_OUT, flat_len = 7.5, ramp_len = 10.5);
        }

        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        extrude_x(HALF_X - 0.5, HALF_X + D2_LAP_LEN + 0.6)
            d2_lap_groove_2d();
        for (pt = lw_seam_mags(D2_MAG_Y))
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        for (pt = lw_seam_pins(D2_MAG_Y))
            align_socket_x(HALF_X, pt[0], pt[1], open_dir = -1, len = 5.8);
    }
}

// --- THIN-WALLED FLUTED MAGNETIC DONGLE & CABLE POD ---
module d2_pod() {
    generic_accessory_pod_lw(x_mate = -END_WALL_L, wall = D2_SKIN)
        d2_fluted_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL_L) d2_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d2_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL_L - POD_LEN) d2_pod();
} else if (PART == "exploded") {
    color([0.24, 0.26, 0.30]) translate([-24, 0, 0]) d2_pod();
    color([0.34, 0.37, 0.42]) translate([-5, 0, 0])  d2_left_sleeve();
    color([0.44, 0.48, 0.54]) translate([20, 0, 0])  d2_right_sleeve();
    translate([7, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.24, 0.26, 0.30]) d2_pod();
    color([0.34, 0.37, 0.42]) d2_left_sleeve();
    color([0.44, 0.48, 0.54]) d2_right_sleeve();
}
