// ============================================================================
// 00 - Quick-Print Fit-Check Test Ring (~12 min print in PLA on P2S 0.6mm HF)
// Slide this over your Keychron K2 Max (Plastic Frame) first to confirm exact
// sliding clearance & keycap air gap before printing a full case!
// ============================================================================
include <k2max_common.scad>

RING_HEIGHT = 18.0; // Z height on build plate (mm)

module fit_check_ring() {
    difference() {
        linear_extrude(height = RING_HEIGHT, convexity = 6)
            difference() {
                k2_outer_profile_2d(wall = WALL_4, outer_r = 6.5);
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            }
        // Subtle entrance lead-in chamfer on bottom inner rim
        translate([0, 0, -0.1])
            linear_extrude(height = 1.6, convexity = 6)
                k2_inner_profile_2d(extra_offset = 0.6, r = 3.5);
    }
}

fit_check_ring();
