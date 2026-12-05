// ============================================================================
// 00 - Quick-Print Fit-Check Test Ring (v2 Lightweight - ~8 min print in PLA)
// Uses exact v2 1.90 mm (3-perimeter) wall thickness & K2 Max sliding fit!
// ============================================================================
include <k2max_common.scad>

RING_HEIGHT = 16.0;

module fit_check_ring() {
    difference() {
        linear_extrude(height = RING_HEIGHT, convexity = 6)
            difference() {
                k2_outer_profile_2d(wall = WALL_3, outer_r = 5.5);
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            }
        translate([0, 0, -0.1])
            linear_extrude(height = 1.5, convexity = 6)
                k2_inner_profile_2d(extra_offset = 0.6, r = 3.5);
    }
}

fit_check_ring();
