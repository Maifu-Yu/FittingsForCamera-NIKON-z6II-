// Nikon Z6 II dedicated L-bracket
// Rebuilt to follow the proportions of commercial plates more closely.
//
// Reference inputs used for this redesign:
// - Nikon Z6 II body size: 134 x 100.5 x 69.5 mm
// - Commercial L-bracket envelopes commonly fall around:
//   length 102-110 mm, width 38-39 mm, height 81-85 mm
//
// Sources consulted on 2026-05-07:
// - SmallRig 2947 listing: 148 x 92.8 x 64.5 mm overall package/product dims
// - Leofoto LPN-Z7 listing: 102 x 38 x 81 mm
// - Sunwayfoto PNLO-Z6II listing: 110 x 39 x 81 mm

$fn = 72;

// Camera reference only
camera_width = 134;
camera_height = 100.5;
camera_depth = 69.5;

// Bracket envelope based on dedicated Z6II plates
plate_length = 106;
plate_width = 39;
upright_height = 82;

// Arca geometry
arca_bottom_width = 38;
arca_top_width = 26;
arca_height = 4.8;

// Main structure
top_plate_thickness = 4.5;
wall_thickness = 5.0;
pad_thickness = 1.2;
fillet_r = 2.5;
base_total_height = top_plate_thickness + arca_height;

// Fit and layout
sensor_center_from_left = 53;
body_side_clearance = 1.2;
plate_front_back_offset = (camera_depth - plate_width) / 2;
side_wall_y0 = 1.5;
side_wall_y1 = plate_width - 1.5;
side_wall_x0 = 0;
side_wall_x1 = wall_thickness;

// Bottom screw slot
screw_slot_length = 16;
screw_slot_width = 6.8;
screw_head_d = 13.5;
screw_head_depth = 3.0;

// Anti-twist registration
rear_lip_thickness = 1.8;
rear_lip_height = 3.0;
side_lip_thickness = 1.6;
side_lip_height = 2.2;
side_lip_length = 18;

// Access windows and reliefs
battery_cutout_x0 = 58;
battery_cutout_x1 = 92;
battery_cutout_y0 = 7;
battery_cutout_y1 = 32;

bottom_relief_x0 = 14;
bottom_relief_x1 = 97;
bottom_relief_y0 = 6;
bottom_relief_y1 = 33;
bottom_relief_depth = 2.0;

port_window_y0 = 7;
port_window_y1 = 32;
port_window_z0 = 20;
port_window_z1 = 63;

screen_relief_y0 = 28;
screen_relief_y1 = 39.2;
screen_relief_z0 = 48;
screen_relief_z1 = 82;

// Safety stop screw placeholders
stop_screw_d = 2.6;
stop_screw_depth = 3.0;

module rounded_box(size = [10, 10, 10], r = 2) {
    x = size[0];
    y = size[1];
    z = size[2];
    hull() {
        for (ix = [r, x - r], iy = [r, y - r], iz = [r, z - r]) {
            translate([ix, iy, iz]) sphere(r = r);
        }
    }
}

module rounded_rect_2d(x, y, r) {
    offset(r = r)
        offset(delta = -r)
            square([x, y], center = false);
}

module rounded_cut(size = [10, 10, 10], r = 2) {
    linear_extrude(height = size[2])
        rounded_rect_2d(size[0], size[1], r);
}

module base_arca() {
    translate([0, plate_width / 2, 0])
        rotate([90, 0, 90])
            linear_extrude(height = plate_length)
                polygon(points = [
                    [-arca_top_width / 2, 0],
                    [ arca_top_width / 2, 0],
                    [ arca_bottom_width / 2, arca_height],
                    [-arca_bottom_width / 2, arca_height]
                ]);
}

module top_plate() {
    translate([0, 0, arca_height])
        rounded_box([plate_length, plate_width, top_plate_thickness], r = fillet_r);
}

module corner_spine() {
    // Thickened lower corner that ties the base and upright together.
    hull() {
        translate([1.0, 2.0, base_total_height])
            cube([wall_thickness - 0.5, plate_width - 4.0, 10]);
        translate([1.0, 7.0, base_total_height + 10])
            cube([wall_thickness - 0.5, plate_width - 14.0, 22]);
    }
}

module upright_wall() {
    translate([side_wall_x0, side_wall_y0, base_total_height])
        rounded_box(
            [side_wall_x1 - side_wall_x0, side_wall_y1 - side_wall_y0, upright_height],
            r = 2
        );
}

module portrait_arca() {
    rail_z0 = base_total_height + 7;
    rail_len = upright_height - 14;

    translate([side_wall_x0, plate_width / 2, rail_z0])
        linear_extrude(height = rail_len)
            polygon(points = [
                [-arca_height, -arca_bottom_width / 2],
                [0,           -arca_top_width / 2],
                [0,            arca_top_width / 2],
                [-arca_height,  arca_bottom_width / 2]
            ]);
}

module anti_twist_features() {
    // Rear lip
    translate([8, plate_width - rear_lip_thickness, base_total_height])
        cube([28, rear_lip_thickness, rear_lip_height]);

    // Left-side lip around the camera body edge
    translate([6, plate_width - side_lip_thickness, base_total_height])
        cube([side_lip_length, side_lip_thickness, side_lip_height]);

    // Thin protective pad strip under the camera contact area
    translate([8, 4, base_total_height])
        cube([plate_length - 16, plate_width - 8, pad_thickness]);
}

module camera_mount_slot() {
    slot_x = sensor_center_from_left;
    slot_y = plate_width / 2;

    translate([slot_x, slot_y, arca_height - 0.1])
        linear_extrude(height = top_plate_thickness + 0.3)
            hull() {
                translate([-screw_slot_length / 2, 0]) circle(d = screw_slot_width);
                translate([ screw_slot_length / 2, 0]) circle(d = screw_slot_width);
            }

    translate([slot_x, slot_y, arca_height - 0.1])
        cylinder(d = screw_head_d, h = screw_head_depth + 0.2);
}

module battery_door_relief() {
    translate([battery_cutout_x0, battery_cutout_y0, arca_height - 0.1])
        rounded_cut(
            [battery_cutout_x1 - battery_cutout_x0, battery_cutout_y1 - battery_cutout_y0, top_plate_thickness + 0.3],
            r = 3
        );
}

module bottom_relief() {
    translate([bottom_relief_x0, bottom_relief_y0, arca_height + top_plate_thickness - bottom_relief_depth])
        rounded_cut(
            [bottom_relief_x1 - bottom_relief_x0, bottom_relief_y1 - bottom_relief_y0, bottom_relief_depth + 0.2],
            r = 3
        );
}

module port_window() {
    translate([side_wall_x0 - 0.1, port_window_y0, base_total_height + port_window_z0])
        rotate([0, 90, 0])
            rounded_cut(
                [port_window_y1 - port_window_y0, port_window_z1 - port_window_z0, wall_thickness + 0.3],
                r = 3
            );
}

module screen_relief() {
    // Open rear-upper corner so the tilting screen and side cables get more room.
    translate([side_wall_x0 - 0.1, screen_relief_y0, base_total_height + screen_relief_z0])
        rotate([0, 90, 0])
            rounded_cut(
                [screen_relief_y1 - screen_relief_y0, screen_relief_z1 - screen_relief_z0, wall_thickness + 0.3],
                r = 2.5
            );
}

module stop_screw_holes() {
    for (xpos = [6, plate_length - 6]) {
        translate([xpos, plate_width / 2, arca_height - stop_screw_depth + 0.2])
            cylinder(d = stop_screw_d, h = stop_screw_depth + 0.4);
    }
}

module sensor_center_mark_bottom() {
    translate([sensor_center_from_left - 0.5, plate_width / 2 - 6, -0.2])
        cube([1.0, 12, 1.2]);
}

module sensor_center_mark_side() {
    translate([-arca_height - 0.2, plate_width / 2 - 6, base_total_height + upright_height / 2 - 0.5])
        cube([1.2, 12, 1.0]);
}

module body_reference() {
    // Disabled by default. Turn on for visual checking only.
    color([0.7, 0.7, 0.7, 0.2])
        translate([0, -plate_front_back_offset, base_total_height])
            cube([camera_width, camera_depth, camera_height]);
}

module bracket() {
    difference() {
        union() {
            base_arca();
            top_plate();
            corner_spine();
            upright_wall();
            portrait_arca();
            anti_twist_features();
        }

        camera_mount_slot();
        battery_door_relief();
        bottom_relief();
        port_window();
        screen_relief();
        stop_screw_holes();
        sensor_center_mark_bottom();
        sensor_center_mark_side();
    }
}

bracket();
// body_reference();
