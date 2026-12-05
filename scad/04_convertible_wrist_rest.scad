// ============================================================================
// DESIGN 4: Convertible Case -> True Ergonomic Magnetic Wrist Rest
// ============================================================================
// Features:
//  - Travel Mode: Slides over K2 Max in two halves (Left + Right assemblies)
//    with flush magnetic center seam + Flush Magnetic Dongle & Cable Pod
//  - Desk Mode: Lift off the two contoured Top Caps and click them together
//    magnetically end-to-end -> forms a true 319 mm wide, 16 -> 25.5 mm
//    ergonomically sloped wrist rest matched to the K2 Max's tall front bezel!
//  - Horizontal split at Z = 23.0 mm gives a dead-flat desk footprint for the
//    wrist rest with smooth palm-friendly rounded edges and zero wasted bulk
//  - Prints 100% support-free vertically on Bambu Lab P2S (0.6 mm HF nozzle)
//
// Usage in OpenSCAD / CLI:
//   PART = "assembly" | "desk_mode" | "exploded"
//        | "left_base" | "right_base" | "left_cap" | "right_cap" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D4_WALL       = 2.60;   // Base shell wall (4 perimeters @ 0.65 mm)
D4_SIDE_WALL  = 9.00;   // Smooth sculpted side walls (>= 1.37 mm solid wall around all 6x3 mm magnets!)
D4_Z_SPLIT    = 23.0;   // Horizontal split plane -> Wrist Cap height = 16.0 mm (front) to 25.5 mm (rear)!
D4_LIP_H      = 3.0;    // Internal stepped registration lip between base and wrist cap

// Smooth sculpted outer silhouette (generous palm-friendly top radii!)
module d4_outer_2d() {
    offset(r = 7.5)
    offset(r = -7.5)
    polygon(points = [
        [-D4_SIDE_WALL,           -D4_WALL],
        [CAV_DEP + D4_SIDE_WALL,  -D4_WALL],
        [CAV_DEP + D4_SIDE_WALL,  CAV_REAR_H + D4_WALL],
        [-D4_SIDE_WALL,           CAV_FRONT_H + D4_WALL]
    ]);
}

// Lower Base half-plane mask (Z <= D4_Z_SPLIT) and Wrist Cap mask (Z >= D4_Z_SPLIT)
module d4_base_mask_2d() {
    translate([-20, -20]) square([CAV_DEP + 40, D4_Z_SPLIT + 20]);
}
module d4_cap_mask_2d() {
    translate([-20, D4_Z_SPLIT]) square([CAV_DEP + 40, 80]);
}

// Base 2D outer & inner profiles
module d4_base_2d() {
    intersection() {
        d4_outer_2d();
        d4_base_mask_2d();
    }
}
module d4_cap_2d() {
    intersection() {
        d4_outer_2d();
        d4_cap_mask_2d();
    }
}

// Vertical magnets along the Z = D4_Z_SPLIT seam (holds Cap solidly to Base in Travel Mode!)
// 3 pairs per half along front wall & 3 pairs along rear wall -> rock solid unit!
function d4_split_mag_x_left()  = [22.0, 80.0, 136.0];
function d4_split_mag_x_right() = [HALF_X + 20.0, HALF_X + 78.0, CAV_LEN - 22.0];
D4_FRONT_MAG_Y = -4.50;
D4_REAR_MAG_Y  = CAV_DEP + 4.50;

module mag_pocket_z(x, y, z_face, open_dir = 1) {
    translate([x, y, open_dir > 0 ? z_face - MAG_H : z_face - 0.1])
        cylinder(d = MAG_D, h = MAG_H + 0.15, $fn = 32);
}

// Center-seam X-magnets (2 in Base walls + 2 in Wrist Cap walls -> snaps wrist rest together!)
function d4_base_seam_mags() = [
    [D4_FRONT_MAG_Y, 10.5],
    [D4_REAR_MAG_Y,  10.5]
];
function d4_cap_seam_mags() = [
    [D4_FRONT_MAG_Y, D4_Z_SPLIT + 5.8],
    [D4_REAR_MAG_Y,  D4_Z_SPLIT + 10.0]
];
function d4_cap_seam_pins() = [
    [D4_FRONT_MAG_Y, D4_Z_SPLIT + 11.5],
    [D4_REAR_MAG_Y,  D4_Z_SPLIT + 17.5]
];

// --- LEFT LOWER BASE ---
module d4_left_base() {
    union() {
        difference() {
            extrude_x(-END_WALL, HALF_X)
                d4_base_2d();
            // Keyboard cavity (lower chassis)
            extrude_x(0, HALF_X + 1.0)
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            // Left switch relief (lower portion)
            left_switch_relief_cut();
            // Center seam X-magnets (opening +X)
            for (pt = d4_base_seam_mags())
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            // Vertical Z-magnets along top split face (Z = D4_Z_SPLIT, opening +Z)
            for (mx = d4_split_mag_x_left()) {
                mag_pocket_z(mx, D4_FRONT_MAG_Y, D4_Z_SPLIT, open_dir = 1);
                mag_pocket_z(mx, D4_REAR_MAG_Y,  D4_Z_SPLIT, open_dir = 1);
            }
            // Lower pod magnets & bottom alignment socket
            for (pt = pod_mag_coords())
                if (pt[1] < D4_Z_SPLIT - 2.0)
                    mag_pocket_x(-END_WALL, pt[0], pt[1], open_dir = -1);
            align_socket_x(-END_WALL, pod_pin_coords()[0][0], pod_pin_coords()[0][1], open_dir = -1, len = 3.2);
        }
        // Center seam shear alignment pins (+X)
        align_pin_x(HALF_X, D4_FRONT_MAG_Y, 17.0, dir = 1, d = 3.8, len = 4.5);
        align_pin_x(HALF_X, D4_REAR_MAG_Y,  17.0, dir = 1, d = 3.8, len = 4.5);
    }
}

// --- RIGHT LOWER BASE ---
module d4_right_base() {
    difference() {
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d4_base_2d();
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        for (pt = d4_base_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        align_socket_x(HALF_X, D4_FRONT_MAG_Y, 17.0, open_dir = -1, len = 5.2);
        align_socket_x(HALF_X, D4_REAR_MAG_Y,  17.0, open_dir = -1, len = 5.2);
        for (mx = d4_split_mag_x_right()) {
            mag_pocket_z(mx, D4_FRONT_MAG_Y, D4_Z_SPLIT, open_dir = 1);
            mag_pocket_z(mx, D4_REAR_MAG_Y,  D4_Z_SPLIT, open_dir = 1);
        }
    }
}

// --- LEFT WRIST-REST TOP CAP (16 mm -> 25.5 mm ergonomic slope!) ---
module d4_left_wrist_cap() {
    union() {
        difference() {
            extrude_x(-END_WALL, HALF_X)
                d4_cap_2d();
            // Hollow interior clearing K2 Max OSA keycaps
            extrude_x(0, HALF_X + 1.0)
                k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            // Left switch relief (upper portion)
            left_switch_relief_cut();
            // Center seam X-magnets (lock Left & Right Caps into a 319 mm Wrist Rest!)
            for (pt = d4_cap_seam_mags())
                mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            // Vertical Z-magnets along bottom split face (Z = D4_Z_SPLIT, opening -Z)
            for (mx = d4_split_mag_x_left()) {
                mag_pocket_z(mx, D4_FRONT_MAG_Y, D4_Z_SPLIT, open_dir = -1);
                mag_pocket_z(mx, D4_REAR_MAG_Y,  D4_Z_SPLIT, open_dir = -1);
            }
            // Upper pod magnets & upper alignment socket
            for (pt = pod_mag_coords())
                if (pt[1] > D4_Z_SPLIT + 2.0)
                    mag_pocket_x(-END_WALL, pt[0], pt[1], open_dir = -1);
            align_socket_x(-END_WALL, pod_pin_coords()[1][0], pod_pin_coords()[1][1], open_dir = -1, len = 3.2);
        }
        // Center seam alignment pins (+X) so Desk-Mode wrist rest stays razor-flush!
        for (pt = d4_cap_seam_pins())
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 3.6, len = 4.5);
    }
}

// --- RIGHT WRIST-REST TOP CAP ---
module d4_right_wrist_cap() {
    difference() {
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d4_cap_2d();
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        for (pt = d4_cap_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        for (pt = d4_cap_seam_pins())
            align_socket_x(HALF_X, pt[0], pt[1], open_dir = -1, len = 5.2);
        for (mx = d4_split_mag_x_right()) {
            mag_pocket_z(mx, D4_FRONT_MAG_Y, D4_Z_SPLIT, open_dir = -1);
            mag_pocket_z(mx, D4_REAR_MAG_Y,  D4_Z_SPLIT, open_dir = -1);
        }
    }
}

// --- FLUSH MAGNETIC DONGLE & CABLE POD ---
module d4_pod() {
    generic_accessory_pod(x_mate = -END_WALL, wall = D4_WALL)
        d4_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left_base") {
    orient_left_for_print(-END_WALL) d4_left_base();
} else if (PART == "right_base") {
    orient_right_for_print(CAV_LEN + END_WALL) d4_right_base();
} else if (PART == "left_cap") {
    orient_left_for_print(-END_WALL) d4_left_wrist_cap();
} else if (PART == "right_cap") {
    orient_right_for_print(CAV_LEN + END_WALL) d4_right_wrist_cap();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL - POD_LEN) d4_pod();
} else if (PART == "desk_mode") {
    // Show K2 Max keyboard on desk with the joined Wrist Rest caps in front of it!
    k2_keyboard_ghost();
    translate([0, -CAV_DEP - 14, -D4_Z_SPLIT]) {
        color([0.62, 0.50, 0.38]) d4_left_wrist_cap();
        color([0.68, 0.56, 0.44]) d4_right_wrist_cap();
    }
} else if (PART == "exploded") {
    color([0.32, 0.34, 0.38]) translate([-26, 0, 0]) d4_pod();
    color([0.38, 0.42, 0.46]) translate([-4, 0, 0])  d4_left_base();
    color([0.44, 0.48, 0.52]) translate([18, 0, 0])  d4_right_base();
    color([0.64, 0.52, 0.40]) translate([-4, 0, 20]) d4_left_wrist_cap();
    color([0.70, 0.58, 0.46]) translate([18, 0, 20]) d4_right_wrist_cap();
    translate([7, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.32, 0.34, 0.38]) d4_pod();
    color([0.38, 0.42, 0.46]) d4_left_base();
    color([0.44, 0.48, 0.52]) d4_right_base();
    color([0.64, 0.52, 0.40]) d4_left_wrist_cap();
    color([0.70, 0.58, 0.46]) d4_right_wrist_cap();
}
