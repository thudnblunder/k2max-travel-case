// ============================================================================
// DESIGN 5: Floating-Rail Minimalist Pill Shell (Ultra-Clean Monolith Flagship)
// ============================================================================
// Features:
//  - Pure, uninterrupted smooth pill-shaped silhouette: ZERO external ribs,
//    ZERO protruding latches, ZERO steps - just razor-clean hairline seams
//  - Precision internal floating bezel rails touch ONLY the lower chassis edges
//    and underside, keeping keycaps floating under a generous 5.2 mm air dome
//  - Recessed 1.0 mm felt/microfiber strip channels along the inner rails for
//    scratch-free luxury glide (works great with or without felt strips!)
//  - 4 pairs of 100% hidden 6x3 mm seam magnets + 2 shear pins + internal dust lip
//  - Matching smooth pill Magnetic Dongle & USB-C Cable Pod on the left end
//  - Prints 100% support-free vertically on Bambu Lab P2S (0.6 mm HF nozzle)
//
// Usage in OpenSCAD / CLI:
//   PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D5_WALL       = 3.40;   // Smooth outer top/bottom wall
D5_SIDE_WALL  = 12.00;  // Sculptural smooth pill side walls (hides 6x3 mm magnets with >=1.25 mm margin!)
D5_PILL_R     = 12.0;   // Large Apple/Dieter-Rams smooth pill corner radius
D5_TOP_EXTRA  = 1.40;   // Extra keycap air-dome clearance (total 5.2 mm above OSA keycaps!)
D5_FLOAT_GAP  = 1.50;   // Side air relief above the floating chassis guide rails
D5_LAP_LEN    = 7.00;   // Hidden internal dust-seal overlap collar

// Pure, unbroken smooth pill-shaped outer silhouette
module d5_outer_2d() {
    offset(r = D5_PILL_R)
    offset(r = -D5_PILL_R)
    polygon(points = [
        [-D5_SIDE_WALL,           -D5_WALL],
        [CAV_DEP + D5_SIDE_WALL,  -D5_WALL],
        [CAV_DEP + D5_SIDE_WALL,  CAV_REAR_H + D5_TOP_EXTRA + D5_WALL],
        [-D5_SIDE_WALL,           CAV_FRONT_H + D5_TOP_EXTRA + D5_WALL]
    ]);
}

// Floating-rail inner cavity:
// - At lower bezel height (Z in [0..16]), exact sliding fit at Y in [0..CAV_DEP]
//   with subtle recessed 1.0 mm felt-strip channels at Z in [4..12]!
// - Above the chassis (Z > 16), widens by +1.5 mm per side & rises +1.4 mm higher
//   so the upper keycap zone floats completely untouched!
module d5_inner_cavity_2d() {
    union() {
        // Base keyboard chassis guide zone
        k2_inner_profile_2d(extra_offset = 0, r = 3.0);

        // Expanded upper floating dome (clears upper bezel & OSA keycaps generously)
        offset(r = 4.0) offset(r = -4.0)
        polygon(points = [
            [-D5_FLOAT_GAP,          15.5],
            [CAV_DEP + D5_FLOAT_GAP, 15.5],
            [CAV_DEP + D5_FLOAT_GAP, CAV_REAR_H + D5_TOP_EXTRA],
            [-D5_FLOAT_GAP,          CAV_FRONT_H + D5_TOP_EXTRA]
        ]);

        // Optional 1.0 mm deep x 8.0 mm wide adhesive felt-strip channels on lower rails
        translate([-1.0, 4.0]) square([1.5, 8.0]);
        translate([CAV_DEP - 0.5, 4.0]) square([1.5, 8.0]);
        // Bottom desk-side felt strip lanes (clear of K2 Max rubber feet)
        translate([22.0, -0.9]) square([10.0, 1.4]);
        translate([CAV_DEP - 32.0, -0.9]) square([10.0, 1.4]);
    }
}

// 4 completely hidden 6x3 mm seam magnets inside the thick smooth pill side walls
function d5_seam_mags() = [
    [-7.60,          10.5],
    [-7.60,          29.5],
    [CAV_DEP + 7.60, 11.5],
    [CAV_DEP + 7.60, 37.5]
];

// 2 hidden shear-alignment pins centered in the smooth side walls
function d5_seam_pins() = [
    [-7.60,          20.0],
    [CAV_DEP + 7.60, 24.5]
];

// Hidden internal lap-joint tongue & groove (dust seal along top/bottom perimeter)
module d5_lap_tongue_2d() {
    difference() {
        offset(delta = 1.4) d5_inner_cavity_2d();
        d5_inner_cavity_2d();
    }
}
module d5_lap_groove_2d() {
    offset(delta = 1.4 + SLIDE_TOL) d5_inner_cavity_2d();
}

// --- LEFT SLEEVE ---
module d5_left_sleeve() {
    union() {
        difference() {
            union() {
                extrude_x(-END_WALL, HALF_X)
                    d5_outer_2d();
                extrude_x(HALF_X - 0.5, HALF_X + D5_LAP_LEN)
                    d5_lap_tongue_2d();
            }
            extrude_x(0, HALF_X + D5_LAP_LEN + 1.0)
                d5_inner_cavity_2d();
            left_switch_relief_cut();
            for (pt = d5_seam_mags())
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            left_endwall_pod_interface(-END_WALL);
        }
        for (pt = d5_seam_pins())
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 4.0, len = 5.0);
    }
}

// --- RIGHT SLEEVE ---
module d5_right_sleeve() {
    difference() {
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d5_outer_2d();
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

// --- MATCHING ULTRA-CLEAN PILL MAGNETIC DONGLE & CABLE POD ---
module d5_pod() {
    generic_accessory_pod(x_mate = -END_WALL, wall = D5_WALL)
        d5_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL) d5_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL) d5_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL - POD_LEN) d5_pod();
} else if (PART == "exploded") {
    color([0.16, 0.17, 0.19]) translate([-26, 0, 0]) d5_pod();
    color([0.22, 0.23, 0.26]) translate([-6, 0, 0])  d5_left_sleeve();
    color([0.28, 0.29, 0.33]) translate([22, 0, 0])  d5_right_sleeve();
    translate([8, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.16, 0.17, 0.19]) d5_pod();
    color([0.22, 0.23, 0.26]) d5_left_sleeve();
    color([0.28, 0.29, 0.33]) d5_right_sleeve();
}
