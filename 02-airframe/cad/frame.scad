// Parametric Sub-250g Multirotor Airframe (Run 2 — V3.0 Control & V3.5 FDM Kit)
// All dimensions in millimeters (mm). Manifold CSG geometry.
// Default: variant = "V3.0" (Tie-Break #1 Winner; 30.00 g SLS PA12-CF control, 142 mm WB)
// Alternate: variant = "V3.5" (FDM Print-It-Yourself Kit; 34.50 g PAHT-CF/PET-CF, 156 mm WB)

variant = "V3.0"; // "V3.0" or "V3.5"

$fn = 36;

// --- Variant-Selected Parameters ---
wheelbase       = (variant == "V3.5") ? 156.0 : 142.0; // Diagonal motor-to-motor (mm)
arm_width       = (variant == "V3.5") ?   4.5 :   3.5; // Horizontal arm width b (mm)
arm_height      = (variant == "V3.5") ?   8.5 :   8.0; // Vertical box-beam height h (mm)
arm_wall        = 1.2;                                  // Hollow box-beam wall thickness (mm)
plate_thick_bot = (variant == "V3.5") ?   2.5 :   2.2; // Bottom plate thickness (mm)
plate_thick_top = (variant == "V3.5") ?   2.0 :   1.8; // Top plate thickness (mm)
standoff_h      = 20.0;                                 // M2x20 aluminum standoff height (mm)

// --- Fixed Commons Geometry ---
body_len        = 58.0; // X-axis center body length (mm)
body_wid        = 38.0; // Y-axis center body width (mm)
fc_mount_pitch  = 25.5; // 25.5x25.5 mm whoop/toothpick AIO mount (M2, rotated 45 deg)
motor_pcd       =  9.0; // 9x9 mm 4-bolt M2 motor mount (T-Motor F1404 2900KV)
motor_hub_dia   = 15.0; // Motor pad outer diameter (mm)
motor_shaft_d   =  4.2; // Center shaft clearance hole (mm)
m2_clear_d      =  2.2; // M2 screw clearance hole (mm)
m2_insert_d     =  3.2; // M2x3.5 brass heat-set insert boss bore (mm)
cam_width       = 19.2; // Walksnail Avatar HD V2 19x19 mm camera cage spacing (mm)
arm_angle       = 45.0; // True-X arm angle (deg)
motor_radius    = wheelbase / 2.0;

module rounded_rect(len, wid, r, h) {
    hull() {
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (len/2 - r), sy * (wid/2 - r), 0])
                cylinder(r = r, h = h);
        }
    }
}

module arm_beam() {
    arm_len = motor_radius;
    difference() {
        union() {
            // Solid outer box-beam arm
            translate([0, -arm_width/2, 0])
                cube([arm_len, arm_width, arm_height]);
            // Motor mounting pad
            translate([arm_len, 0, 0])
                cylinder(d = motor_hub_dia, h = plate_thick_bot + 1.5);
        }
        // Weight-saving internal box-beam pocket (leaves 1.2 mm walls, closed at root & tip)
        translate([22.0, -(arm_width - 2*arm_wall)/2, arm_wall])
            cube([arm_len - 34.0, arm_width - 2*arm_wall, arm_height - 2*arm_wall]);
        // Motor center shaft clearance
        translate([arm_len, 0, -0.5])
            cylinder(d = motor_shaft_d, h = arm_height + 2.0);
        // 4x M2 motor mount holes on 9x9 mm square (45 deg aligned)
        for (a = [45, 135, 225, 315]) {
            translate([arm_len + (motor_pcd/2)*cos(a), (motor_pcd/2)*sin(a), -0.5])
                cylinder(d = m2_clear_d, h = arm_height + 2.0);
        }
    }
}

module bottom_chassis() {
    difference() {
        union() {
            // Center bottom plate
            rounded_rect(body_len, body_wid, 4.0, plate_thick_bot);
            // 4x True-X box-beam arms
            for (ang = [45, 135, 225, 315]) {
                rotate([0, 0, ang]) arm_beam();
            }
            // Front camera cheek plates (19x19 mm Walksnail spacing)
            for (sy = [-1, 1]) {
                translate([body_len/2 - 10.0, sy * (cam_width/2 + 1.25) - 1.25, 0])
                    cube([12.0, 2.5, standoff_h]);
            }
        }
        // 25.5x25.5 mm AIO FC mounting holes (rotated 45 deg, M2)
        for (a = [0, 90, 180, 270]) {
            translate([(fc_mount_pitch/sqrt(2))*cos(a), (fc_mount_pitch/sqrt(2))*sin(a), -0.5])
                cylinder(d = m2_clear_d, h = plate_thick_bot + 1.0);
        }
        // 4x M2 standoff / heat-set insert bosses at body corners
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (body_len/2 - 5.0), sy * (body_wid/2 - 5.0), -0.5])
                cylinder(d = m2_insert_d, h = plate_thick_bot + 1.0);
        }
        // Center weight-relief cutout for MTF-01 optical flow + ToF sensor (+14 mm X)
        translate([14.0, 0, -0.5])
            cylinder(d = 10.0, h = plate_thick_bot + 1.0);
        // Battery strap slots (X = -2.0 mm CG-balanced pack center)
        for (sy = [-1, 1]) {
            translate([-9.5, sy * 12.5 - 1.25, -0.5])
                cube([15.5, 2.5, plate_thick_bot + 1.0]);
        }
    }
}

module top_plate() {
    translate([0, 0, standoff_h])
    difference() {
        rounded_rect(body_len - 4.0, body_wid - 4.0, 3.5, plate_thick_top);
        // 4x M2 standoff top holes
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * (body_len/2 - 5.0), sy * (body_wid/2 - 5.0), -0.5])
                cylinder(d = m2_clear_d, h = plate_thick_top + 1.0);
        }
        // Rear GNSS/antenna zip-tie slots
        translate([-body_len/2 + 8.0, -8.0, -0.5])
            cube([3.0, 16.0, plate_thick_top + 1.0]);
    }
}

bottom_chassis();
top_plate();

// This fails if the printed or SLS prototype exceeds 30.00 g (V3.0) or 34.50 g (V3.5), fails the cantilever/tap-test thresholds in stiffness-method.md, or interferes with 3.0"/3.5" propeller tip clearance.
