// Parametric L-bracket quick release plate for Nikon Z6 II ("z62")
// Designed for FDM 3D printing and manual export to STL in OpenSCAD.
//
// Assumptions:
// - Uses Arca-Swiss style male dovetails on the bottom and left side.
// - Mounts to the camera with a metal 1/4"-20 screw added after printing.
// - Prioritizes printability and easy dimension tweaks over exact OEM fit.

$fn = 64;

// Camera-facing footprint
camera_base_length = 72;   // Along lens axis
camera_base_width = 44;    // Across camera bottom
top_plate_thickness = 6;

// Arca-Swiss style quick-release geometry
arca_bottom_width = 38;
arca_top_width = 26;
arca_height = 5;

// L-bracket geometry
corner_radius = 5;
base_margin_front = 8;
base_margin_back = 10;
base_margin_outer = 10;
upright_height = 78;
upright_wall_thickness = 6;
upright_clearance_from_body = 8;
side_rail_length = 62;

// Camera mounting slot
screw_slot_length = 18;
screw_slot_width = 7.2;
screw_head_counterbore_d = 14;
screw_head_counterbore_h = 3.2;

// Anti-twist lips that register against the camera body
lip_height = 2.2;
lip_thickness = 2.0;
front_lip_length = 20;
side_lip_length = 22;

// Lightweight cutouts
bottom_relief_depth = 2.4;
window_width = 32;
window_height = 28;
window_corner_radius = 4;

// Derived dimensions
base_length = camera_base_length + base_margin_front + base_margin_back;
base_width = camera_base_width + base_margin_outer + upright_clearance_from_body + upright_wall_thickness;
base_total_height = top_plate_thickness + arca_height;
upright_outer_y = base_width;
camera_pad_y0 = 0;
camera_pad_y1 = camera_base_width;
upright_inner_y = camera_pad_y1 + upright_clearance_from_body;
upright_outer_face_y = upright_outer_y;

module rounded_block(size = [10, 10, 10], r = 2) {
    x = size[0];
    y = size[1];
    z = size[2];
    hull() {
        for (ix = [r, x - r], iy = [r, y - r], iz = [r, z - r]) {
            translate([ix, iy, iz]) sphere(r = r);
        }
    }
}

module rounded_rect_cutout(size = [10, 10, 5], r = 2) {
    x = size[0];
    y = size[1];
    z = size[2];
    linear_extrude(height = z)
        offset(r = r)
            offset(delta = -r)
                square([x, y], center = false);
}

module arca_profile_2d() {
    polygon(points = [
        [-arca_top_width / 2, 0],
        [ arca_top_width / 2, 0],
        [ arca_bottom_width / 2, arca_height],
        [-arca_bottom_width / 2, arca_height]
    ]);
}

module bottom_arca_rail(length) {
    translate([0, base_width / 2, 0])
        rotate([90, 0, 90])
            linear_extrude(height = length)
                arca_profile_2d();
}

module side_arca_rail(length) {
    rail_x_center = base_length - 21;
    rail_z0 = base_total_height + (upright_height - length) / 2;

    translate([rail_x_center, upright_outer_face_y, rail_z0])
        linear_extrude(height = length)
            polygon(points = [
                [-arca_bottom_width / 2, 0],
                [-arca_top_width / 2, arca_height],
                [ arca_top_width / 2, arca_height],
                [ arca_bottom_width / 2, 0]
            ]);
}

module base_plate_body() {
    translate([0, 0, arca_height])
        rounded_block([base_length, base_width, top_plate_thickness], r = corner_radius);
}

module upright_body() {
    translate([base_length - 36, upright_inner_y, base_total_height])
        rounded_block([30, upright_wall_thickness, upright_height], r = 3);
}

module anti_twist_lips() {
    // Front lip
    translate([
        (base_margin_back + camera_base_length - front_lip_length) / 2,
        camera_pad_y0 + 1.5,
        base_total_height
    ])
        cube([front_lip_length, lip_thickness, lip_height]);

    // Left lip against the camera's sidewall
    translate([
        base_margin_back + 8,
        camera_pad_y0 + camera_base_width - lip_thickness,
        base_total_height
    ])
        cube([side_lip_length, lip_thickness, lip_height]);
}

module camera_mount_slot() {
    slot_x = base_margin_back + camera_base_length / 2;
    slot_y = camera_base_width / 2;

    translate([slot_x, slot_y, arca_height - 0.1])
        linear_extrude(height = top_plate_thickness + 0.2)
            hull() {
                translate([-screw_slot_length / 2, 0]) circle(d = screw_slot_width);
                translate([ screw_slot_length / 2, 0]) circle(d = screw_slot_width);
            }

    translate([slot_x, slot_y, arca_height - 0.1])
        cylinder(d = screw_head_counterbore_d, h = screw_head_counterbore_h + 0.2);
}

module base_relief_cutout() {
    translate([18, 10, arca_height + top_plate_thickness - bottom_relief_depth])
        rounded_rect_cutout(
            size = [base_length - 36, base_width - 20, bottom_relief_depth + 0.2],
            r = 4
        );
}

module side_window_cutout() {
    translate([
        base_length - 33,
        upright_inner_y - 0.1,
        base_total_height + 18
    ])
        rotate([90, 0, 0])
            rounded_rect_cutout(
                size = [window_width, window_height, upright_wall_thickness + 0.2],
                r = window_corner_radius
            );
}

module assembly() {
    difference() {
        union() {
            bottom_arca_rail(base_length);
            base_plate_body();
            upright_body();
            side_arca_rail(side_rail_length);
            anti_twist_lips();
        }

        camera_mount_slot();
        base_relief_cutout();
        side_window_cutout();
    }
}

assembly();
