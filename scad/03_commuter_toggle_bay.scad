// ============================================================================
// DESIGN 3: Rugged Commuter (Flush Recessed T-Locks + Oversized Dongle/Cable Pod)
// ============================================================================
// Features:
//  - Clean architectural chamfered/faceted hardshell (zero external snag points)
//  - Mechanical backpack-proof locking: 2 FLUSH recessed sliding T-lock keys
//    (print flat in PETG!) that nest 100% flush into front & rear wall pockets
//    straddling the center seam, backed by 4 hidden 6x3 mm magnets + lap joint
//  - Oversized 40 mm deep Magnetic Commuter Pod with removable organizer tray
//    holding: coiled USB-C cable + 2.4 GHz USB-A dongle + switch/keycap puller
//  - Prints 100% support-free on Bambu Lab P2S (0.6 mm HF nozzle)
//
// Usage in OpenSCAD / CLI:
//   PART = "assembly" | "exploded" | "left" | "right" | "pod" | "locks"
// ============================================================================
include <k2max_common.scad>

PART = "assembly";

D3_WALL       = 3.15;   // 5 perimeters @ 0.63 mm (extra rugged for heavy commutes)
D3_SIDE_THK   = 10.50;  // Thickened front/rear armor rails (cleanly house flush T-locks + 6x3 magnets)
D3_CHAMFER    = 6.50;   // Clean 45-deg industrial bevel on all 4 longitudinal edges
D3_LAP_LEN    = 7.00;   // Center seam dust-seal lap joint
D3_POD_LEN    = 40.0;   // Oversized commuter pod (cable + dongle + puller/adapter)

// Flush recessed sliding lock key geometry (nests completely flush in wall pocket!)
LOCK_LEN      = 28.0;   // Total X span straddling HALF_X (14 mm into each half)
LOCK_H        = 13.0;   // Z height of flush lock bar
LOCK_D        = 3.40;   // Y depth recessed into front/rear wall
LOCK_TAB_X    = 6.0;    // Retention neck width on each side

// Faceted/chamfered 2D outer profile (clean beveled industrial aesthetic)
module d3_outer_2d() {
    y0 = -D3_SIDE_THK;
    y1 = CAV_DEP + D3_SIDE_THK;
    z0 = -D3_WALL;
    zf = CAV_FRONT_H + D3_WALL;
    zr = CAV_REAR_H  + D3_WALL;
    c  = D3_CHAMFER;
    polygon(points = [
        [y0 + c, z0],
        [y1 - c, z0],
        [y1,     z0 + c],
        [y1,     zr - c],
        [y1 - c, zr],
        [y0 + c, zf],
        [y0,     zf - c],
        [y0,     z0 + c]
    ]);
}

// 4 hidden 6x3 mm magnets centered at Y = -6.12 / CAV_DEP + 6.12 (>= 1.25 mm solid wall both sides)
function d3_seam_mags() = [
    [-6.12,          8.5],
    [-6.12,          CAV_FRONT_H - 7.5],
    [CAV_DEP + 6.12, 9.5],
    [CAV_DEP + 6.12, CAV_REAR_H - 8.5]
];

// Flush T-slot pocket carved into front (side=-1) or rear (side=+1) wall at seam
// Shaped with 45-deg dovetail retention rails along X so the lock slides in vertically
// or snaps cleanly and resists any pull-apart force along X!
module d3_lock_pocket(side = -1) {
    yc = side < 0 ? -D3_SIDE_THK : CAV_DEP + D3_SIDE_THK;
    zc = side < 0 ? CAV_FRONT_H * 0.50 : CAV_REAR_H * 0.50;
    tol = 0.25;
    // Recessed bow-tie / dogbone pocket straddling HALF_X (mechanically locks X pull!)
    translate([HALF_X, yc, zc])
        rotate([side < 0 ? -90 : 90, 0, 0])
            translate([0, 0, -0.2])
            linear_extrude(height = LOCK_D + 0.2, convexity = 6)
                polygon(points = [
                    [-LOCK_LEN/2 - tol, -LOCK_H/2 - tol],
                    [-LOCK_TAB_X - tol, -LOCK_H/2 - tol],
                    [-LOCK_TAB_X/2 - tol, -LOCK_H/2 + 2.6 - tol],
                    [ LOCK_TAB_X/2 + tol, -LOCK_H/2 + 2.6 - tol],
                    [ LOCK_TAB_X + tol, -LOCK_H/2 - tol],
                    [ LOCK_LEN/2 + tol, -LOCK_H/2 - tol],
                    [ LOCK_LEN/2 + tol,  LOCK_H/2 + tol],
                    [ LOCK_TAB_X + tol,  LOCK_H/2 + tol],
                    [ LOCK_TAB_X/2 + tol,  LOCK_H/2 - 2.6 + tol],
                    [-LOCK_TAB_X/2 - tol,  LOCK_H/2 - 2.6 + tol],
                    [-LOCK_TAB_X - tol,  LOCK_H/2 + tol],
                    [-LOCK_LEN/2 - tol,  LOCK_H/2 + tol]
                ]);
    // Subtle center magnet pocket behind lock bar so the flush lock snaps in magnetically!
    translate([HALF_X, side < 0 ? yc + LOCK_D - 0.1 : yc - LOCK_D - MAG_H + 0.1, zc])
        rotate([-90, 0, 0])
            cylinder(d = MAG_D, h = MAG_H + 0.2, $fn = 32);
}

// Standalone Flush Bow-Tie Mechanical Lock Key (print flat in PETG, x2!)
module d3_lock_key() {
    difference() {
        union() {
            linear_extrude(height = LOCK_D - 0.15, convexity = 6)
                offset(r = 0.8) offset(r = -0.8)
                polygon(points = [
                    [-LOCK_LEN/2, -LOCK_H/2],
                    [-LOCK_TAB_X, -LOCK_H/2],
                    [-LOCK_TAB_X/2, -LOCK_H/2 + 2.6],
                    [ LOCK_TAB_X/2, -LOCK_H/2 + 2.6],
                    [ LOCK_TAB_X, -LOCK_H/2],
                    [ LOCK_LEN/2, -LOCK_H/2],
                    [ LOCK_LEN/2,  LOCK_H/2],
                    [ LOCK_TAB_X,  LOCK_H/2],
                    [ LOCK_TAB_X/2,  LOCK_H/2 - 2.6],
                    [-LOCK_TAB_X/2,  LOCK_H/2 - 2.6],
                    [-LOCK_TAB_X,  LOCK_H/2],
                    [-LOCK_LEN/2,  LOCK_H/2]
                ]);
        }
        // Subtle 3-bar tactile grip micro-grooves on outer face (flush!)
        for (gx = [-5, 0, 5])
            translate([gx - 0.7, -LOCK_H * 0.28, LOCK_D - 0.9])
                cube([1.4, LOCK_H * 0.56, 1.0]);
        // Center magnet pocket on back face to hold key snugly in recess
        translate([0, 0, -0.1])
            cylinder(d = MAG_D, h = min(MAG_H, LOCK_D - 1.1), $fn = 32);
    }
}

// Lap-joint inner seal ring
module d3_lap_tongue_2d() {
    difference() {
        k2_inner_profile_2d(extra_offset = 1.4, r = 3.5);
        k2_inner_profile_2d(extra_offset = 0,   r = 3.5);
    }
}
module d3_lap_groove_2d() {
    k2_inner_profile_2d(extra_offset = 1.4 + SLIDE_TOL, r = 3.5);
}

// --- LEFT SLEEVE ---
module d3_left_sleeve() {
    difference() {
        union() {
            extrude_x(-END_WALL, HALF_X)
                d3_outer_2d();
            extrude_x(HALF_X - 0.5, HALF_X + D3_LAP_LEN)
                d3_lap_tongue_2d();
        }
        extrude_x(0, HALF_X + D3_LAP_LEN + 1.0)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        left_switch_relief_cut();
        for (pt = d3_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = 1);
        d3_lock_pocket(-1);
        d3_lock_pocket( 1);
        left_endwall_pod_interface(-END_WALL);
    }
}

// --- RIGHT SLEEVE ---
module d3_right_sleeve() {
    difference() {
        extrude_x(HALF_X, CAV_LEN + END_WALL)
            d3_outer_2d();
        extrude_x(HALF_X - 1.0, CAV_LEN)
            k2_inner_profile_2d(extra_offset = 0, r = 3.5);
        extrude_x(HALF_X - 0.5, HALF_X + D3_LAP_LEN + 0.6)
            d3_lap_groove_2d();
        for (pt = d3_seam_mags())
            mag_pocket_x(HALF_X, pt[0], pt[1], open_dir = -1);
        d3_lock_pocket(-1);
        d3_lock_pocket( 1);
    }
}

// --- OVERSIZED 40 mm MAGNETIC COMMUTER ACCESSORY POD (Cable + Dongle + Puller) ---
module d3_commuter_pod() {
    x_mate  = -END_WALL;
    x_outer = x_mate - D3_POD_LEN;
    union() {
        difference() {
            extrude_x(x_outer, x_mate)
                d3_outer_2d();

            // 1. Large coiled USB-C cable bay (Y in [14, 78])
            extrude_x(x_outer + POD_WALL, x_mate + 0.2)
                offset(r = 3.5) offset(r = -3.5)
                polygon(points = [
                    [14.0, 4.0],
                    [78.0, 4.0],
                    [78.0, CAV_FRONT_H + 1.0],
                    [14.0, CAV_FRONT_H - 5.0]
                ]);

            // 2. Center keycap/switch puller or USB-C-to-A adapter channel (Y in [81, 91.5])
            //    (stops cleanly around alignment pin wall at Y=90.25 -> place slot at Y=[80.5..87])
            translate([x_outer + POD_WALL + 2.0, 80.5, 4.0])
                cube([D3_POD_LEN, 6.5, 32.0]);

            // 3. Dedicated 2.4 GHz USB-A dongle cradle (Y in [94.5, 110.5])
            translate([x_outer + POD_WALL + 8.0, 94.5, 17.0])
                cube([D3_POD_LEN, DONGLE_W, DONGLE_H]);
            // Finger access scoop
            translate([x_mate - 14.0, 94.5, 13.5])
                cube([15.0, DONGLE_W, DONGLE_H + 6.5]);

            // 4. Lower adapter / spare switches pocket
            translate([x_outer + POD_WALL + 4.0, 94.5, 4.0])
                cube([D3_POD_LEN, 14.5, 10.0]);

            // Hidden 4 corner magnets
            for (pt = pod_mag_coords())
                mag_pocket_x(x_mate, pt[0], pt[1], open_dir = 1);

            // Subtle bottom-center thumbnail notch
            translate([x_mate - 2.0, CAV_DEP * 0.5 - 9.0, -D3_WALL - 0.5])
                cube([2.5, 18.0, 2.2]);
        }

        // Solid alignment pins at Y = 90.25
        for (pt = pod_pin_coords())
            align_pin_x(x_mate, pt[0], pt[1], dir = 1, d = 4.2, len = 2.8);
    }
}

// Helper to place lock keys in assembled position for preview renders
module d3_locks_assembled() {
    // Front lock
    translate([HALF_X, -D3_SIDE_THK + LOCK_D - 0.1, CAV_FRONT_H * 0.50])
        rotate([90, 0, 0]) d3_lock_key();
    // Rear lock
    translate([HALF_X, CAV_DEP + D3_SIDE_THK - LOCK_D + 0.1, CAV_REAR_H * 0.50])
        rotate([-90, 0, 0]) d3_lock_key();
}

// --- OUTPUT DISPATCH ---
if (PART == "left") {
    orient_left_for_print(-END_WALL) d3_left_sleeve();
} else if (PART == "right") {
    orient_right_for_print(CAV_LEN + END_WALL) d3_right_sleeve();
} else if (PART == "pod") {
    orient_left_for_print(-END_WALL - D3_POD_LEN) d3_commuter_pod();
} else if (PART == "locks") {
    // Pair of lock keys lying flat on build plate (print in PETG!)
    translate([0, -10, 0]) d3_lock_key();
    translate([0,  10, 0]) d3_lock_key();
} else if (PART == "exploded") {
    color([0.26, 0.30, 0.28]) translate([-28, 0, 0]) d3_commuter_pod();
    color([0.33, 0.38, 0.35]) translate([-6, 0, 0])  d3_left_sleeve();
    color([0.41, 0.47, 0.43]) translate([22, 0, 0])  d3_right_sleeve();
    color([0.82, 0.42, 0.18]) {
        translate([HALF_X + 8, -D3_SIDE_THK - 12, CAV_FRONT_H * 0.50])
            rotate([90, 0, 0]) d3_lock_key();
        translate([HALF_X + 8, CAV_DEP + D3_SIDE_THK + 12, CAV_REAR_H * 0.50])
            rotate([-90, 0, 0]) d3_lock_key();
    }
    translate([8, 0, 0]) k2_keyboard_ghost();
} else {
    color([0.26, 0.30, 0.28]) d3_commuter_pod();
    color([0.33, 0.38, 0.35]) d3_left_sleeve();
    color([0.41, 0.47, 0.43]) d3_right_sleeve();
    color([0.82, 0.42, 0.18]) d3_locks_assembled();
}
