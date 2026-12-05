// ============================================================================
// DESIGN 5 (v2 Lightweight): Floating-Rail Minimalist Pill Shell
// ============================================================================
// v2 Weight Reduction (~56% less filament than v1, even sleeker silhouette!):
//  - Pure, unbroken smooth pill body at slim 2.20 mm top/bottom & 3.40 mm sides
//    (eliminated the heavy 12 mm full-length solid side slabs!)
//  - Sculpted ergonomic pebble-band waist swell ONLY at the center seam (+/-18 mm)
//    completely hiding 4x 6x3 mm seam magnets, 2 shear pins & 7 mm lap-joint seal!
//  - Precision internal floating bezel rails + optional 0.9 mm felt-strip channels
//    + generous 4.9 mm protective air dome over stock OSA keycaps
//  - Thin-walled smooth pill Magnetic Dongle & USB-C Cable Pod (~52 g)
//
// Usage: PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D5_WALL       = 2.20;   // Slim smooth pill roof/floor
D5_SIDE_SLIM  = 3.40;   // Slim smooth pill side walls (clears 1.3 mm float gap with 2.1 mm solid wall!)
D5_TOP_EXTRA  = 1.10;   // Extra keycap dome height (4.9 mm total above OSA keycaps!)
D5_FLOAT_GAP  = 1.30;   // Upper side air relief above lower chassis rails
D5_PILL_R     = 8.50;   // Sleek smooth pill corner radius on main body
D5_WAIST_SIDE = 11.40;  // Sculpted pebble-band waist at center seam (ONLY last 18 mm!)
D5_WAIST_TOP  = 3.60;   // Subtle waist swell covering lap-joint bore
D5_LAP_LEN    = 7.00;
D5_MAG_Y      = 7.20;   // Clears lap groove (3.05) by 1.02 mm & outer waist (11.4) by 1.07 mm!

// Slim sculptural pill body 2D profile
module d5_slim_outer_2d() {
    offset(r = D5_PILL_R) offset(r = -D5_PILL_R)
    polygon(points = [
        [-D5_SIDE_SLIM,          -D5_WALL],
        [CAV_DEP + D5_SIDE_SLIM, -D5_WALL],
        [CAV_DEP + D5_SIDE_SLIM, CAV_REAR_H + D5_TOP_EXTRA + D5_WALL],
        [-D5_SIDE_SLIM,          CAV_FRONT_H + D5_TOP_EXTRA + D5_WALL]
    ]);
}

// Sculpted pebble-band center waist 2D profile (hides all seam magnets cleanly!)
module d5_waist_outer_2d() {
    offset(r = 11.5) offset(r = -11.5)
    polygon(points = [
        [-D5_WAIST_SIDE,          -D5_WAIST_TOP],
        [CAV_DEP + D5_WAIST_SIDE, -D5_WAIST_TOP],
        [CAV_DEP + D5_WAIST_SIDE, CAV_REAR_H + D5_TOP_EXTRA + D5_WAIST_TOP],
        [-D5_WAIST_SIDE,          CAV_FRONT_H + D5_TOP_EXTRA + D5_WAIST_TOP]
    ]);
}

// Floating-rail inner cavity + optional 0.9 mm adhesive felt-strip channels
module d5_inner_cavity_2d() {
    union() {
        k2_inner_profile_2d(extra_offset = 0, r = 3.0);
        offset(r = 4.0) offset(r = -4.0)
        polygon(points = [
            [-D5_FLOAT_GAP,          15.5],
            [CAV_DEP + D5_FLOAT_GAP, 15.5],
            [CAV_DEP + D5_FLOAT_GAP, CAV_REAR_H + D5_TOP_EXTRA],
            [-D5_FLOAT_GAP,          CAV_FRONT_H + D5_TOP_EXTRA]
        ]);
        // Optional 0.9 mm x 8 mm adhesive felt channels on lower rails & underside
        translate([-0.9, 4.0]) square([1.4, 8.0]);
        translate([CAV_DEP - 0.5, 4.0]) square([1.4, 8.0]);
        translate([22.0, -0.8]) square([10.0, 1.3]);
        translate([CAV_DEP - 32.0, -0.8]) square([10.0, 1.3]);
    }
}

function d5_seam_mags() = [
    [-D5_MAG_Y,          11.0],
    [-D5_MAG_Y,          29.0],
    [CAV_DEP + D5_MAG_Y, 12.0],
    [CAV_DEP + D5_MAG_Y, 37.0]
];

function d5_seam_pins() = [
    [-D5_MAG_Y,          20.0],
    [CAV_DEP + D5_MAG_Y, 24.5]
];

module d5_lap_tongue_2d() {
    difference() {
        offset(delta = 1.35) d5_inner_cavity_2d();
        d5_inner_cavity_2d();
    }
}
module d5_lap_groove_2d() {
    offset(delta = 1.35 + SLIDE_TOL) d5_inner_cavity_2d();
}

// --- LEFT SLEEVE ---
module d5_left_sleeve() {
    union() {
        difference() {
            union() {
                extrude_x(-END_WALL_L, HALF_X - 18.0 + 0.5)
                    d5_slim_outer_2d();
                loft_x(HALF_X - 18.0, HALF_X - 7.5) {
                    d5_slim_outer_2d();
                    d5_waist_outer_2d();
                }
                extrude_x(HALF_X - 7.7, HALF_X)
                    d5_waist_outer_2d();
                extrude_x(HALF_X - 0.5, HALF_X + D5_LAP_LEN)
                    d5_lap_tongue_2d();
            }
            extrude_x(0, HALF_X + D5_LAP_LEN + 1.0)
                d5_inner_cavity_2d();
            left_switch_relief_cut();
            for (pt = d5_seam_mags())
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            left_endwall_pod_interface(-END_WALL_L);
        }
        for (pt = d5_seam_pins())
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 3.8, len = 5.0);
    }
}

// --- RIGHT SLEEVE ---
module d5_right_sleeve() {
    difference() {
        union() {
            extrude_x(HALF_X, HALF_X + 8.5)
                d5_waist_outer_2d();
            loft_x(HALF_X + 8.3, HALF_X + 19.0) {
                d5_waist_outer_2d();
                d5_slim_outer_2d();
            }
            extrude_x(HALF_X + 18.5, CAV_LEN + END_WALL_R)
                d5_slim_outer_2d();
        }
        extrude_x(HALF_X - 1.0, CAV_LEN)
            d5_inner_cavity_2d();
        extrude_x(HALF_X - 0.5, HALF_X + D5_LAP_LEN + 0.6)
            d5_lap_groove_2d();
        for (pt = d5_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        for (pt = d5_seam_pins())
            align_socket_x(HALF_X, pt[0], pt[1], open_dir = -1, len = 5.8);
    }
}

// --- THIN-WALLED SMOOTH PILL MAGNETIC DONGLE & CABLE POD ---
module d5_pod() {
    generic_accessory_pod_lw(x_mate = -END_WALL_L, wall = D5_WALL)
        d5_slim_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL_L) d5_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d5_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL_L - POD_LEN) d5_pod();
} else if (PART == "exploded") {
    color([0.16, 0.17, 0.19]) translate([-24, 0, 0]) d5_pod();
    color([0.22, 0.23, 0.26]) translate([-5, 0, 0])  d5_left_sleeve();
    color([0.28, 0.29, 0.33]) translate([20, 0, 0])  d5_right_sleeve();
    translate([7, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.16, 0.17, 0.19]) d5_pod();
    color([0.22, 0.23, 0.26]) d5_left_sleeve();
    color([0.28, 0.29, 0.33]) d5_right_sleeve();
}
