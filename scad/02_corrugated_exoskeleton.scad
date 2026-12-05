// ============================================================================
// DESIGN 2: Corrugated Exoskeleton (Rimowa-Style Fluted Monolith + Magnets)
// ============================================================================
// Features:
//  - Continuous longitudinal fluted corrugations on top & bottom for extreme
//    crush stiffness at low weight & ultra-fast 0.6 mm HF perimeter printing
//  - Razor-clean flush stepped lap-joint center seam (zero external straps!)
//  - 4 pairs of hidden 6x3 mm magnets in smooth side rails + 2 shear pins
//  - Matching fluted magnetic Dongle & USB-C Cable Pod on the left end
//  - Prints 100% support-free vertically on Bambu Lab P2S
//
// Usage in OpenSCAD / CLI:
//   PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D2_WALL       = 2.50;   // Core shell thickness (4 perimeters @ 0.625 mm)
D2_RAIL_EXTRA = 7.80;   // Smooth front/rear structural spine (10.3 mm total -> >=1.17 mm around 6x3 magnets)
D2_FLUTE_N    = 9;      // Number of top/bottom architectural ribs
D2_FLUTE_H    = 2.40;   // Corrugation rib height (mm)
D2_LAP_LEN    = 7.50;   // Stepped perimeter lap-joint overlap (mm)

// Sloped roof height helper at position y in [0..CAV_DEP]
function d2_roof_z(y) = CAV_FRONT_H + (CAV_REAR_H - CAV_FRONT_H) * (y / CAV_DEP);

// 2D Corrugated Exoskeleton outer profile
module d2_outer_2d() {
    union() {
        // Core rounded-wedge body with widened smooth front & rear rails
        k2_outer_profile_2d(wall = D2_WALL, outer_r = 6.0, extra_y = D2_RAIL_EXTRA);

        // Top architectural longitudinal flutes (9 rounded ribs spanning Y=12..CAV_DEP-12)
        y0 = 12.0;
        y1 = CAV_DEP - 12.0;
        step = (y1 - y0) / (D2_FLUTE_N - 1);
        for (i = [0 : D2_FLUTE_N - 1]) {
            yc = y0 + i * step;
            zc = d2_roof_z(yc) + D2_WALL;
            // Rounded trapezoidal flute rib
            translate([yc, zc])
                rotate([0, 0, atan2(CAV_REAR_H - CAV_FRONT_H, CAV_DEP)])
                offset(r = 1.0) offset(r = -1.0)
                polygon(points = [
                    [-4.0, -1.0],
                    [ 4.0, -1.0],
                    [ 2.2,  D2_FLUTE_H],
                    [-2.2,  D2_FLUTE_H]
                ]);
        }

        // Bottom longitudinal flutes (also act as crisp desk anti-scuff rails)
        for (i = [0 : D2_FLUTE_N - 1]) {
            yc = y0 + i * step;
            translate([yc, -D2_WALL])
                offset(r = 0.9) offset(r = -0.9)
                polygon(points = [
                    [-3.8,  1.0],
                    [ 3.8,  1.0],
                    [ 2.0, -D2_FLUTE_H + 0.4],
                    [-2.0, -D2_FLUTE_H + 0.4]
                ]);
        }
    }
}

// 4 hidden 6x3 mm seam magnets centered at Y = -6.0 / CAV_DEP + 6.0 (>= 1.17 mm solid wall both sides)
function d2_seam_mags() = [
    [-6.00,          10.5],
    [-6.00,          CAV_FRONT_H - 9.5],
    [CAV_DEP + 6.00, 11.5],
    [CAV_DEP + 6.00, CAV_REAR_H - 10.5]
];

// 2 sturdy shear-alignment pins in the center of the front & rear rails
function d2_seam_pins() = [
    [-6.00,          CAV_FRONT_H * 0.5],
    [CAV_DEP + 6.00, CAV_REAR_H  * 0.5]
];

// Lap-joint inner ring profile (clean dust-seal step around keyboard cavity)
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
                extrude_x(-END_WALL, HALF_X)
                    d2_outer_2d();
                // Clean perimeter lap-joint tongue extending +X
                extrude_x(HALF_X - 0.5, HALF_X + D2_LAP_LEN)
                    d2_lap_tongue_2d();
            }

            // Main keyboard cavity
            extrude_x(0, HALF_X + D2_LAP_LEN + 1.0)
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);

            // Left-edge switch relief
            left_switch_relief_cut();

            // Hidden seam magnet pockets (opening +X)
            for (pt = d2_seam_mags())
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);

            // Left endwall interface for matching Fluted Magnetic Pod
            left_endwall_pod_interface(-END_WALL);
        }

        // Integral tapered alignment pins protruding +X on front & rear rails
        for (pt = d2_seam_pins())
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 4.2, len = 5.5);
    }
}

// --- RIGHT SLEEVE ---
module d2_right_sleeve() {
    difference() {
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d2_outer_2d();

        // Main keyboard cavity
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);

        // Matching lap-joint stepped socket at seam mouth
        extrude_x(HALF_X - 0.5, HALF_X + D2_LAP_LEN + 0.6)
            d2_lap_groove_2d();

        // Hidden seam magnet pockets (opening -X)
        for (pt = d2_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);

        // Matching alignment pin sockets (opening -X)
        for (pt = d2_seam_pins())
            align_socket_x(HALF_X, pt[0], pt[1], open_dir = -1, len = 6.2);
    }
}

// --- FLUTED MAGNETIC DONGLE & CABLE POD ---
module d2_pod() {
    generic_accessory_pod(x_mate = -END_WALL, wall = D2_WALL)
        d2_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL) d2_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL) d2_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL - POD_LEN) d2_pod();
} else if (PART == "exploded") {
    color([0.24, 0.26, 0.30]) translate([-26, 0, 0]) d2_pod();
    color([0.34, 0.37, 0.42]) translate([-6, 0, 0])  d2_left_sleeve();
    color([0.44, 0.48, 0.54]) translate([22, 0, 0])  d2_right_sleeve();
    translate([8, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.24, 0.26, 0.30]) d2_pod();
    color([0.34, 0.37, 0.42]) d2_left_sleeve();
    color([0.44, 0.48, 0.54]) d2_right_sleeve();
}
