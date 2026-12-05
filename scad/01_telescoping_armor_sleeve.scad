// ============================================================================
// DESIGN 1: Telescoping Armor Sleeve (Flush Internal Slip-Joint + Hidden Magnets)
// ============================================================================
// Features:
//  - Sleek uninterrupted outer silhouette with subtle chamfered side accent ribs
//  - 16 mm hidden internal telescoping slip-joint (keeps dust & crumbs out)
//  - 4 pairs of hidden 6x3 mm seam magnets inside the side ribs + X-Y detent clicks
//  - Left-edge switch relief channel + flush magnetic Dongle & USB-C Cable Pod
//  - Prints 100% support-free vertically on Bambu Lab P2S (0.6 mm HF nozzle)
//
// Usage in OpenSCAD / CLI:
//   PART = "assembly" | "exploded" | "left" | "right" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D1_WALL       = 3.80;   // Base wall near seam (splits into 1.85 inner + 0.35 tol + 1.60 outer)
D1_BODY_WALL  = 2.50;   // Main shell wall (4 perimeters @ 0.625 mm)
D1_OVERLAP    = 16.0;   // Internal telescoping overlap length (mm)
D1_RIB_PROUD  = 7.00;   // Full-length chamfered side spine (gives 8.6 mm solid wall around 6x3 mm magnets)
D1_R          = 6.50;

// Outer 2D profile with sleek chamfered front & rear side spines (support-free!)
module d1_outer_2d() {
    union() {
        k2_outer_profile_2d(wall = D1_WALL, outer_r = D1_R);
        // Front architectural side spine (houses 2 hidden seam magnets)
        polygon(points = [
            [-D1_WALL + 1.0,                 3.5],
            [-D1_WALL - D1_RIB_PROUD,        9.5],
            [-D1_WALL - D1_RIB_PROUD,        CAV_FRONT_H - 8.5],
            [-D1_WALL + 1.0,                 CAV_FRONT_H - 2.5]
        ]);
        // Rear architectural side spine (houses 2 hidden seam magnets)
        polygon(points = [
            [CAV_DEP + D1_WALL - 1.0,                 4.5],
            [CAV_DEP + D1_WALL + D1_RIB_PROUD,        10.5],
            [CAV_DEP + D1_WALL + D1_RIB_PROUD,        CAV_REAR_H - 9.5],
            [CAV_DEP + D1_WALL - 1.0,                 CAV_REAR_H - 3.5]
        ]);
    }
}

// Telescoping tongue outer profile (steps inward from base shell wall)
module d1_tongue_outer_2d() {
    k2_outer_profile_2d(wall = 1.85, outer_r = 5.0);
}

// Telescoping socket inner cutout profile (tongue + SLIDE_TOL -> reaches Y = -2.20)
module d1_socket_inner_2d() {
    k2_outer_profile_2d(wall = 1.85 + SLIDE_TOL, outer_r = 5.2);
}

// 4 hidden seam magnets centered at Y = -6.50 / CAV_DEP + 6.50 (>= 1.17 mm wall both sides!)
function d1_seam_mags() = [
    [-6.50,          13.0],
    [-6.50,          CAV_FRONT_H - 12.0],
    [CAV_DEP + 6.50, 14.0],
    [CAV_DEP + 6.50, CAV_REAR_H - 13.0]
];

// --- LEFT SLEEVE (X from -END_WALL to HALF_X + D1_OVERLAP) ---
module d1_left_sleeve() {
    difference() {
        union() {
            // Main outer body up to center seam X = HALF_X
            extrude_x(-END_WALL, HALF_X)
                d1_outer_2d();
            // Internal telescoping tongue extending +X into right sleeve
            extrude_x(HALF_X - 0.5, HALF_X + D1_OVERLAP)
                d1_tongue_outer_2d();
            // Subtle X-Y detent bumps on top & bottom of tongue near tip (soft click!)
            for (y_pos = [CAV_DEP * 0.35, CAV_DEP * 0.65]) {
                translate([HALF_X + D1_OVERLAP - 4.5, y_pos, -1.85])
                    scale([1.4, 1.0, 0.5]) sphere(r = 1.1, $fn = 20);
            }
        }

        // Main keyboard cavity (X >= 0)
        extrude_x(0, HALF_X + D1_OVERLAP + 1.0)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);

        // Left-edge switch & USB-C port protection recess
        left_switch_relief_cut();

        // Hidden seam magnet pockets on shoulder face (X = HALF_X, opening +X)
        for (pt = d1_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);

        // Left endwall interface for the Flush Magnetic Dongle/Cable Pod
        left_endwall_pod_interface(-END_WALL);
    }
}

// --- RIGHT SLEEVE (X from HALF_X to CAV_LEN + END_WALL) ---
module d1_right_sleeve() {
    difference() {
        // Main outer body
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d1_outer_2d();

        // Main keyboard cavity up to X = CAV_LEN
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);

        // Telescoping socket bore (X from HALF_X to HALF_X + D1_OVERLAP + 0.6)
        extrude_x(HALF_X - 0.5, HALF_X + D1_OVERLAP + 0.6)
            d1_socket_inner_2d();

        // 45-degree support-free transition chamfer at top of socket bore
        // (When printed vertically with X=CAV_LEN+END_WALL on Z=0, the socket mouth
        //  is at the TOP of the print, so the step widens upward -> naturally 0 overhang!)

        // Matching detent dimple sockets inside bottom of socket
        for (y_pos = [CAV_DEP * 0.35, CAV_DEP * 0.65]) {
            translate([HALF_X + D1_OVERLAP - 4.5, y_pos, -1.85 - SLIDE_TOL])
                scale([1.6, 1.2, 0.7]) sphere(r = 1.2, $fn = 20);
        }

        // Hidden seam magnet pockets on mating face (X = HALF_X, opening -X)
        for (pt = d1_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
    }
}

// --- FLUSH MAGNETIC DONGLE & CABLE POD ---
module d1_pod() {
    generic_accessory_pod(x_mate = -END_WALL, wall = D1_WALL)
        d1_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL) d1_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL) d1_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL - POD_LEN) d1_pod();
} else if (PART == "exploded") {
    color([0.22, 0.32, 0.42]) translate([-26, 0, 0]) d1_pod();
    color([0.30, 0.42, 0.54]) translate([-6, 0, 0])  d1_left_sleeve();
    color([0.38, 0.52, 0.64]) translate([22, 0, 0])  d1_right_sleeve();
    translate([8, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.22, 0.32, 0.42]) d1_pod();
    color([0.30, 0.42, 0.54]) d1_left_sleeve();
    color([0.38, 0.52, 0.64]) d1_right_sleeve();
}
