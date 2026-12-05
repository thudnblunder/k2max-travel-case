// ============================================================================
// DESIGN 4 (v2 Lightweight): Convertible Case -> True Ergonomic Wrist Rest
// ============================================================================
// v2 Weight Reduction (~54% less filament than v1!):
//  - Slim 2.20 mm sculpted walls along the body (dropped full-length 9 mm slabs!)
//  - 3 compact 40-deg support-free localized vertical magnet nodes per half
//    along the Z = 23.0 mm split line + localized center-seam magnetic clasps
//  - Desk Mode still snaps magnetically into a dead-flat 319 mm wide,
//    16 -> 25.5 mm ergonomically sloped wrist rest matched to the K2 Max bezel!
//  - Thin-walled hollowed Magnetic Dongle & USB-C Cable Pod (~50 g)
//
// Usage: PART = "assembly" | "desk_mode" | "exploded"
//             | "left_base" | "right_base" | "left_cap" | "right_cap" | "pod"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D4_WALL       = 2.20;   // Slim rigid 3-4 perimeter shell
D4_SIDE_W     = 2.30;   // Main slim front/rear walls
D4_BOSS_OUT   = 9.00;   // Localized vertical & seam magnet node projection
D4_MAG_Y      = 4.65;   // Centered in 9.00 mm boss (>= 1.22 mm wall both sides!)
D4_Z_SPLIT    = 23.0;   // Horizontal split -> Wrist Cap height = 15.7 -> 25.2 mm!

module d4_slim_outer_2d() {
    offset(r = 6.5) offset(r = -6.5)
    polygon(points = [
        [-D4_SIDE_W,          -D4_WALL],
        [CAV_DEP + D4_SIDE_W, -D4_WALL],
        [CAV_DEP + D4_SIDE_W, CAV_REAR_H + D4_WALL],
        [-D4_SIDE_W,          CAV_FRONT_H + D4_WALL]
    ]);
}

module d4_boss_outer_2d() {
    offset(r = 7.0) offset(r = -7.0)
    polygon(points = [
        [-D4_BOSS_OUT,          -D4_WALL],
        [CAV_DEP + D4_BOSS_OUT, -D4_WALL],
        [CAV_DEP + D4_BOSS_OUT, CAV_REAR_H + D4_WALL],
        [-D4_BOSS_OUT,          CAV_FRONT_H + D4_WALL]
    ]);
}

module d4_base_mask_2d() { translate([-20, -20]) square([CAV_DEP + 40, D4_Z_SPLIT + 20]); }
module d4_cap_mask_2d()  { translate([-20, D4_Z_SPLIT]) square([CAV_DEP + 40, 80]); }

module d4_base_slim_2d() { intersection() { d4_slim_outer_2d(); d4_base_mask_2d(); } }
module d4_cap_slim_2d()  { intersection() { d4_slim_outer_2d(); d4_cap_mask_2d();  } }

// Support-free localized vertical-split magnet node centered at X = xc
// (Tapers cleanly at 40-deg on BOTH +X and -X sides -> zero supports vertically!)
module d4_split_node(xc, is_cap = false) {
    z0 = is_cap ? D4_Z_SPLIT : D4_Z_SPLIT - 8.0;
    z1 = is_cap ? D4_Z_SPLIT + 8.0 : D4_Z_SPLIT;
    flat_h = 4.8; // half-width of flat zone (9.6 mm total -> cleanly holds 6.25 mm magnet!)
    ramp   = 7.0; // 40-deg chamfer length on each side
    for (side = [-1, 1]) {
        y_in  = side < 0 ? -D4_SIDE_W + 1.0 : CAV_DEP + D4_SIDE_W - 1.0;
        y_out = side < 0 ? -D4_BOSS_OUT     : CAV_DEP + D4_BOSS_OUT;
        y_s   = side < 0 ? -D4_SIDE_W       : CAV_DEP + D4_SIDE_W;
        // Center flat block
        extrude_x(xc - flat_h, xc + flat_h)
            polygon(points = [
                [y_in, z0], [y_out, z0], [y_out, z1], [y_in, z1]
            ]);
        // -X 40-deg taper
        hull() {
            extrude_x(xc - flat_h, xc - flat_h + 0.2)
                polygon(points = [[y_in, z0], [y_out, z0], [y_out, z1], [y_in, z1]]);
            extrude_x(xc - flat_h - ramp, xc - flat_h - ramp + 0.2)
                polygon(points = [[y_in, z0], [y_s, z0], [y_s, z1], [y_in, z1]]);
        }
        // +X 40-deg taper
        hull() {
            extrude_x(xc + flat_h - 0.2, xc + flat_h)
                polygon(points = [[y_in, z0], [y_out, z0], [y_out, z1], [y_in, z1]]);
            extrude_x(xc + flat_h + ramp - 0.2, xc + flat_h + ramp)
                polygon(points = [[y_in, z0], [y_s, z0], [y_s, z1], [y_in, z1]]);
        }
    }
}

// Support-free localized center-seam clasp node (at X = HALF_X)
module d4_seam_clasp(half = -1, is_cap = false) {
    x_f = HALF_X + half * 7.5;
    x_r = HALF_X + half * 16.5;
    xa = min(HALF_X, x_f); xb = max(HALF_X, x_f);
    z0_f = is_cap ? D4_Z_SPLIT : 3.5;
    z1_f = is_cap ? CAV_FRONT_H - 1.5 : D4_Z_SPLIT;
    z0_r = is_cap ? D4_Z_SPLIT : 3.5;
    z1_r = is_cap ? CAV_REAR_H - 1.5 : D4_Z_SPLIT;

    for (s = [[-1, z0_f, z1_f], [1, z0_r, z1_r]]) {
        side = s[0]; z0 = s[1]; z1 = s[2];
        y_in  = side < 0 ? -D4_SIDE_W + 1.0 : CAV_DEP + D4_SIDE_W - 1.0;
        y_out = side < 0 ? -D4_BOSS_OUT     : CAV_DEP + D4_BOSS_OUT;
        y_s   = side < 0 ? -D4_SIDE_W       : CAV_DEP + D4_SIDE_W;
        extrude_x(xa, xb)
            polygon(points = [[y_in, z0], [y_out, z0], [y_out, z1], [y_in, z1]]);
        hull() {
            extrude_x(half < 0 ? x_f : x_f - 0.2, half < 0 ? x_f + 0.2 : x_f)
                polygon(points = [[y_in, z0], [y_out, z0], [y_out, z1], [y_in, z1]]);
            extrude_x(half < 0 ? x_r : x_r - 0.2, half < 0 ? x_r + 0.2 : x_r)
                polygon(points = [[y_in, z0], [y_s, z0], [y_s, z1], [y_in, z1]]);
        }
    }
}

// 3 pairs of vertical split magnets per half (keeps travel halves rock-solid!)
function d4_split_x_left()  = [22.0, 80.0, 132.0];
function d4_split_x_right() = [HALF_X + 24.0, HALF_X + 78.0, CAV_LEN - 22.0];

module mag_pocket_z(x, y, z_face, open_dir = 1) {
    translate([x, y, open_dir > 0 ? z_face - MAG_H : z_face - 0.1])
        cylinder(d = MAG_D, h = MAG_H + 0.15, $fn = 32);
}

function d4_base_seam_mags() = [ [-D4_MAG_Y, 10.5], [CAV_DEP + D4_MAG_Y, 10.5] ];
function d4_cap_seam_mags()  = [ [-D4_MAG_Y, D4_Z_SPLIT + 5.8], [CAV_DEP + D4_MAG_Y, D4_Z_SPLIT + 10.0] ];
function d4_cap_seam_pins()  = [ [-D4_MAG_Y, D4_Z_SPLIT + 11.2], [CAV_DEP + D4_MAG_Y, D4_Z_SPLIT + 17.5] ];

// --- LEFT LOWER BASE ---
module d4_left_base() {
    union() {
        difference() {
            union() {
                extrude_x(-END_WALL_L, HALF_X) d4_base_slim_2d();
                d4_seam_clasp(half = -1, is_cap = false);
                for (mx = d4_split_x_left()) d4_split_node(mx, is_cap = false);
            }
            extrude_x(0, HALF_X + 1.0) k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            left_switch_relief_cut();
            for (pt = d4_base_seam_mags()) mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            for (mx = d4_split_x_left()) {
                mag_pocket_z(mx, -D4_MAG_Y,          D4_Z_SPLIT, open_dir = 1);
                mag_pocket_z(mx, CAV_DEP + D4_MAG_Y, D4_Z_SPLIT, open_dir = 1);
            }
            for (pt = pod_mag_coords())
                if (pt[1] < D4_Z_SPLIT - 2.0)
                    mag_pocket_x(-END_WALL_L, pt[0], pt[1], open_dir = -1);
            align_socket_x(-END_WALL_L, pod_pin_coords()[0][0], pod_pin_coords()[0][1], open_dir = -1, len = 3.0);
        }
        align_pin_x(HALF_X, -D4_MAG_Y,          17.0, dir = 1, d = 3.6, len = 4.5);
        align_pin_x(HALF_X, CAV_DEP + D4_MAG_Y, 17.0, dir = 1, d = 3.6, len = 4.5);
    }
}

// --- RIGHT LOWER BASE ---
module d4_right_base() {
    difference() {
        union() {
            extrude_x(HALF_X, CAV_LEN + END_WALL_R) d4_base_slim_2d();
            d4_seam_clasp(half = 1, is_cap = false);
            for (mx = d4_split_x_right()) d4_split_node(mx, is_cap = false);
        }
        extrude_x(HALF_X - 1.0, CAV_LEN) k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        for (pt = d4_base_seam_mags()) mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        align_socket_x(HALF_X, -D4_MAG_Y,          17.0, open_dir = -1, len = 5.2);
        align_socket_x(HALF_X, CAV_DEP + D4_MAG_Y, 17.0, open_dir = -1, len = 5.2);
        for (mx = d4_split_x_right()) {
            mag_pocket_z(mx, -D4_MAG_Y,          D4_Z_SPLIT, open_dir = 1);
            mag_pocket_z(mx, CAV_DEP + D4_MAG_Y, D4_Z_SPLIT, open_dir = 1);
        }
    }
}

// --- LEFT WRIST-REST TOP CAP ---
module d4_left_wrist_cap() {
    union() {
        difference() {
            union() {
                extrude_x(-END_WALL_L, HALF_X) d4_cap_slim_2d();
                d4_seam_clasp(half = -1, is_cap = true);
                for (mx = d4_split_x_left()) d4_split_node(mx, is_cap = true);
            }
            extrude_x(0, HALF_X + 1.0) k2_inner_profile_2d(extra_offset = 0, r = 3.5);
            left_switch_relief_cut();
            for (pt = d4_cap_seam_mags()) mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
            for (mx = d4_split_x_left()) {
                mag_pocket_z(mx, -D4_MAG_Y,          D4_Z_SPLIT, open_dir = -1);
                mag_pocket_z(mx, CAV_DEP + D4_MAG_Y, D4_Z_SPLIT, open_dir = -1);
            }
            for (pt = pod_mag_coords())
                if (pt[1] > D4_Z_SPLIT + 2.0)
                    mag_pocket_x(-END_WALL_L, pt[0], pt[1], open_dir = -1);
            align_socket_x(-END_WALL_L, pod_pin_coords()[1][0], pod_pin_coords()[1][1], open_dir = -1, len = 3.0);
        }
        for (pt = d4_cap_seam_pins())
            align_pin_x(HALF_X, pt[0], pt[1], dir = 1, d = 3.4, len = 4.5);
    }
}

// --- RIGHT WRIST-REST TOP CAP ---
module d4_right_wrist_cap() {
    difference() {
        union() {
            extrude_x(HALF_X, CAV_LEN + END_WALL_R) d4_cap_slim_2d();
            d4_seam_clasp(half = 1, is_cap = true);
            for (mx = d4_split_x_right()) d4_split_node(mx, is_cap = true);
        }
        extrude_x(HALF_X - 1.0, CAV_LEN) k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        for (pt = d4_cap_seam_mags()) mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        for (pt = d4_cap_seam_pins()) align_socket_x(HALF_X, pt[0], pt[1], open_dir = -1, len = 5.2);
        for (mx = d4_split_x_right()) {
            mag_pocket_z(mx, -D4_MAG_Y,          D4_Z_SPLIT, open_dir = -1);
            mag_pocket_z(mx, CAV_DEP + D4_MAG_Y, D4_Z_SPLIT, open_dir = -1);
        }
    }
}

// --- THIN-WALLED MAGNETIC DONGLE & CABLE POD ---
module d4_pod() {
    generic_accessory_pod_lw(x_mate = -END_WALL_L, wall = D4_WALL)
        d4_slim_outer_2d();
}

// --- OUTPUT DISPATCH ---
if (PART == "left_base") {
    orient_left_for_print(-END_WALL_L) d4_left_base();
} else if (PART == "right_base") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d4_right_base();
} else if (PART == "left_cap") {
    orient_left_for_print(-END_WALL_L) d4_left_wrist_cap();
} else if (PART == "right_cap") {
    orient_right_for_print(CAV_LEN + END_WALL_R) d4_right_wrist_cap();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL_L - POD_LEN) d4_pod();
} else if (PART == "desk_mode") {
    k2_keyboard_ghost();
    translate([0, -CAV_DEP - 14, -D4_Z_SPLIT]) {
        color([0.62, 0.50, 0.38]) d4_left_wrist_cap();
        color([0.68, 0.56, 0.44]) d4_right_wrist_cap();
    }
} else if (PART == "exploded") {
    color([0.32, 0.34, 0.38]) translate([-24, 0, 0]) d4_pod();
    color([0.38, 0.42, 0.46]) translate([-4, 0, 0])  d4_left_base();
    color([0.44, 0.48, 0.52]) translate([16, 0, 0])  d4_right_base();
    color([0.64, 0.52, 0.40]) translate([-4, 0, 18]) d4_left_wrist_cap();
    color([0.70, 0.58, 0.46]) translate([16, 0, 18]) d4_right_wrist_cap();
    translate([6, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.32, 0.34, 0.38]) d4_pod();
    color([0.38, 0.42, 0.46]) d4_left_base();
    color([0.44, 0.48, 0.52]) d4_right_base();
    color([0.64, 0.52, 0.40]) d4_left_wrist_cap();
    color([0.70, 0.58, 0.46]) d4_right_wrist_cap();
}
