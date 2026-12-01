// Follow the Sun: printable parts, prototype v0.1 (Elysian Trails, Nov 2026)
// Units: mm. Print in PETG or ASA (not PLA: it softens around 55-60 C on a roof).
// ASSUMED sizes (check against the real parts before printing):
//   panel 450 x 350 x 25 mm (typical 20 W, 12 V); battery 151 x 65 x 94 mm (12 V 6-7 Ah block);
//   module footprints are typical hobby-board sizes.
// Select a part with -D part="name": tilt_bracket, tilt_arm, electronics_tray,
//   battery_cradle, temp_clip, light_housing, light_lid, shade_cell, shade_row, shade_corner, assembly

part = "assembly";
tilt = 25;            // panel angle in the assembly view (0-45)
$fn = 48;

// ---------- shared ----------
pin_d = 6.5;          // M6 pin / bolt clearance
pivot = [30, 34];     // pivot point on the bracket (x, z)
R_det = 120;          // radius of the angle detent holes
plate_t = 8;          // bracket plate thickness
font = "Liberation Sans:style=Bold";

module engrave_text(t, s=6, d=1) { linear_extrude(d + 0.01) text(t, size=s, font=font, halign="center", valign="center"); }

// ---------- 1. Tilt bracket (print 2, one mirrored) ----------
module bracket_profile() {
    union() {
        square([190, 10]);                                       // foot strip
        hull() {                                                 // body around pivot + arc
            translate(pivot) circle(r=16);
            translate([0, 0]) square([60, 10]);
        }
        intersection() {                                         // the angle sector 0..50 deg
            translate(pivot) circle(r=140);
            translate(pivot) polygon([[0,0], [150, 0], [150*cos(50), 150*sin(50)]]);
        }
        translate([pivot[0], 0]) square([150, pivot[1]]);         // web under the 0-degree edge
    }
}
module tilt_bracket() {
    difference() {
        union() {
            rotate([90, 0, 0]) linear_extrude(plate_t) bracket_profile();
            translate([0, -plate_t - 26, 0]) cube([190, 26, 6]);   // foot flange (outboard)
        }
        // pivot hole
        translate([pivot[0], 1, pivot[1]]) rotate([90, 0, 0]) cylinder(d=pin_d, h=plate_t + 2);
        // detent holes every 5 degrees, 0..45
        for (a = [0:5:45])
            translate([pivot[0] + R_det*cos(a), 1, pivot[1] + R_det*sin(a)])
                rotate([90, 0, 0]) cylinder(d=pin_d, h=plate_t + 2);
        // engraved angle numbers on the outer face
        for (a = [0:5:45])
            translate([pivot[0] + 133*cos(a), -plate_t + 0.99, pivot[1] + 133*sin(a)])
                rotate([90, 0, 0]) rotate([0, 0, 0]) mirror([1,0,0]) mirror([1,0,0])
                    rotate([0,0,0]) linear_extrude(1.01) text(str(a), size=5, font=font, halign="center", valign="center");
        // foot screw holes (to a base board)
        for (x = [20, 95, 170]) translate([x, -plate_t - 13, -1]) cylinder(d=4.5, h=8);
        // name
        translate([105, -plate_t + 0.99, 20]) rotate([90, 0, 0]) linear_extrude(1.01) text("FOLLOW THE SUN", size=4, font=font, halign="center", valign="center");
    }
}

// ---------- 2. Tilt arm (print 2) : L-section, pivots on the bracket, carries the panel ----------
module tilt_arm() {
    difference() {
        union() {
            translate([-14, 0, -12]) cube([214, 8, 24]);           // web
            translate([-14, 8, 6]) cube([214, 30, 6]);             // flange the panel frame sits on
        }
        translate([0, -1, 0]) rotate([-90, 0, 0]) cylinder(d=pin_d, h=10);        // pivot
        translate([R_det, -1, 0]) rotate([-90, 0, 0]) cylinder(d=pin_d, h=10);    // lock-pin hole
        for (x = [60, 175]) hull() {                                              // slots for panel frame bolts
            translate([x - 10, 23, 5]) cylinder(d=pin_d, h=8);
            translate([x + 10, 23, 5]) cylinder(d=pin_d, h=8);
        }
    }
}

// ---------- 3. Electronics tray (drops into an IP65 box) ----------
module board_spot(w, l, label) {
    // raised outline + 4 standoffs for heat-set inserts (M2.5) + embossed label
    difference() { translate([-w/2, -l/2, 0]) cube([w, l, 1.2]); translate([-w/2 + 0.8, -l/2 + 0.8, -1]) cube([w - 1.6, l - 1.6, 4]); }
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx*(w/2 - 3.5), sy*(l/2 - 3.5), 0])
        difference() { cylinder(d=6, h=6); cylinder(d=3.2, h=7); }
    translate([0, -l/2 - 6, 0]) linear_extrude(0.8) text(label, size=4.5, font=font, halign="center", valign="center");
}
module electronics_tray() {
    W = 196; L = 146;
    difference() {
        translate([-W/2, -L/2, -3]) cube([W, L, 3]);
        for (sx = [-1, 1], sy = [-1, 1]) translate([sx*(W/2 - 7), sy*(L/2 - 7), -4]) cylinder(d=4.5, h=6);
        for (x = [-60, -20, 20, 60]) translate([x - 2, L/2 - 18, -4]) cube([4, 8, 6]);   // cable-tie slots
        for (x = [-60, -20, 20, 60]) translate([x - 2, -L/2 + 10, -4]) cube([4, 8, 6]);
    }
    translate([-52, 28, 0]) board_spot(56, 30, "ESP32");
    translate([ 22, 30, 0]) board_spot(44, 22, "5 V BUCK");
    translate([ 74, 30, 0]) board_spot(24, 28, "F3");
    translate([-62, -24, 0]) board_spot(22, 26, "M1");
    translate([-30, -24, 0]) board_spot(22, 26, "M2");
    translate([  2, -24, 0]) board_spot(22, 26, "M3");
    translate([ 40, -22, 0]) board_spot(38, 22, "CLOCK");
    translate([ 78, -22, 0]) board_spot(26, 30, "SD");
}

// ---------- 4. Battery cradle ----------
module battery_cradle() {
    bx = 151; by = 65; t = 3; h = 35; c = 1;
    difference() {
        translate([-(bx/2 + c + t), -(by/2 + c + t), 0]) cube([bx + 2*(c + t), by + 2*(c + t), h]);
        translate([-(bx/2 + c), -(by/2 + c), t]) cube([bx + 2*c, by + 2*c, h]);
        for (x = [-45, 45]) translate([x - 13, -(by/2 + c + t + 1), -1]) cube([26, by + 2*(c + t) + 2, 2.2]); // strap channels
        for (x = [-45, 45]) translate([x - 13, -40, -1]) cube([26, 4, h + 2]);   // strap slots
        for (x = [-45, 45]) translate([x - 13,  36, -1]) cube([26, 4, h + 2]);
        for (x = [-20:10:20], y = [-15, 0, 15]) translate([x, y, -1]) cylinder(d=5, h=5); // vents
        for (sx = [-1, 1]) translate([sx*(bx/2 + c + t + 1), 0, h - 12]) rotate([0, 90, 0]) cylinder(d=4.5, h=10, center=true);
    }
    translate([0, -(by/2 + c + t) + 0.01, h/2]) rotate([90, 0, 0]) linear_extrude(0.8) text("LiFePO4 12.8 V  -  FUSE F2 HERE", size=4, font=font, halign="center", valign="center");
}

// ---------- 5. Panel temperature probe clip (stick to panel back with VHB tape) ----------
module temp_clip() {
    difference() {
        union() {
            translate([-15, -10, 0]) cube([30, 20, 2]);
            translate([-15, -5.6, 0]) cube([30, 11.2, 7.6]);
        }
        translate([-16, 0, 4.0]) rotate([0, 90, 0]) cylinder(d=6.4, h=32);   // 6 mm probe channel
        translate([-16, -2.2, 5.8]) cube([32, 4.4, 4]);                         // snap opening
    }
}

// ---------- 6. Light sensor housing + lid (bolts to the arm flange, same tilt as panel) ----------
module light_housing() {
    difference() {
        union() {
            translate([-17, -14, 0]) cube([34, 28, 14]);
            translate([17, -6, 0]) cube([16, 12, 4]);                           // mounting tab
        }
        translate([-15, -12, 2]) cube([30, 24, 13]);
        translate([27, 0, -1]) cylinder(d=pin_d, h=6);
        translate([-18, -3, 4]) cube([4, 6, 4]);                                // cable exit
    }
    for (sx = [-1, 1]) translate([sx*8, 0, 2]) difference() { cylinder(d=5, h=4); cylinder(d=2.4, h=5); }
}
module light_lid() {
    difference() {
        union() { translate([-17, -14, 0]) cube([34, 28, 2]); translate([-14.8, -11.8, 2]) cube([29.6, 23.6, 2]); }
        translate([0, 0, -1]) cylinder(d=10, h=6);                             // window for the sensor
    }
}

// ---------- 7. Shade cards that hook over the panel frame ----------
module shade_card(w, h, label) {
    difference() {
        cube([w, h, 1.6]);
        translate([w/2, h/2, 0.8]) linear_extrude(1) text(label, size=min(8, w/10), font=font, halign="center", valign="center");
    }
    // hook: over the frame edge (frame lip ~2 mm, 6 mm reach)
    translate([0, h, 0]) cube([w, 2, 9]);
    translate([0, h - 6, 7]) cube([w, 8, 2]);
}

// ---------- assembly view ----------
module panel_block() {
    color([0.75, 0.76, 0.78]) difference() { cube([450, 350, 25]); translate([6, 6, 20]) cube([438, 338, 10]); }
    color([0.92, 0.93, 0.95]) translate([6, 6, 19.5]) cube([438, 338, 1]);
    cw = (438 - 10*3) / 9; ch = (338 - 5*3) / 4;
    for (i = [0:8], j = [0:3]) color([0.1, 0.16, 0.32]) translate([6 + 3 + i*(cw + 3), 6 + 3 + j*(ch + 3), 20]) cube([cw, ch, 1]);
}
module assembly() {
    Y2 = 390;
    color([0.85, 0.82, 0.76]) translate([-70, -45, -10]) cube([470, 480, 10]);          // base board (bought)
    color([0.95, 0.55, 0.15]) tilt_bracket();
    color([0.95, 0.55, 0.15]) translate([0, Y2, 0]) mirror([0, 1, 0]) tilt_bracket();
    translate([pivot[0], 0, pivot[1]]) rotate([0, -tilt, 0]) {
        color([0.2, 0.55, 0.85]) tilt_arm();
        color([0.2, 0.55, 0.85]) translate([0, Y2, 0]) mirror([0, 1, 0]) tilt_arm();
        translate([-60, 20, 12]) panel_block();
    }
    for (y = [-plate_t - 4, Y2 + plate_t + 4])
        color([0.45,0.45,0.45]) translate([pivot[0] + R_det*cos(tilt), y, pivot[1] + R_det*sin(tilt)]) rotate([90,0,0]) cylinder(d=6, h=30, center=true);
    translate([600, 300, 0]) {
        color([0.95, 0.55, 0.15]) translate([0, 0, 3]) electronics_tray();
        color([0.6, 0.6, 0.6, 0.25]) translate([-105, -80, 0]) cube([210, 160, 70]);
    }
    translate([600, 60, 0]) {
        color([0.95, 0.55, 0.15]) battery_cradle();
        color([0.25, 0.25, 0.25]) translate([-75.5, -32.5, 3]) cube([151, 65, 94]);
    }
}

if (part == "tilt_bracket") tilt_bracket();
if (part == "tilt_arm") tilt_arm();
if (part == "electronics_tray") electronics_tray();
if (part == "battery_cradle") battery_cradle();
if (part == "temp_clip") temp_clip();
if (part == "light_housing") light_housing();
if (part == "light_lid") light_lid();
if (part == "shade_cell") shade_card(60, 60, "1 CELL");
if (part == "shade_row") shade_card(200, 60, "1 ROW");
if (part == "shade_corner") shade_card(120, 80, "CORNER");
if (part == "assembly") assembly();

// ---------- parts sheet (all printable parts laid out) ----------
module parts_sheet() {
    c = [0.95, 0.55, 0.15];
    color(c) translate([0, 0, 0]) rotate([-90, 0, 0]) translate([0, 8, 0]) tilt_bracket();
    color(c) translate([0, 190, 0]) rotate([-90, 0, 0]) translate([0, 8, 0]) tilt_bracket();
    color([0.2, 0.55, 0.85]) translate([230, 20, 12]) tilt_arm();
    color([0.2, 0.55, 0.85]) translate([230, 90, 12]) tilt_arm();
    color(c) translate([560, 90, 3]) electronics_tray();
    color(c) translate([330, 260, 0]) battery_cradle();
    color(c) translate([230, 190, 0]) temp_clip();
    color(c) translate([480, 260, 0]) light_housing();
    color(c) translate([540, 260, 0]) light_lid();
    color([0.3, 0.3, 0.3]) translate([0, 300, 0]) shade_card(60, 60, "1 CELL");
    color([0.3, 0.3, 0.3]) translate([80, 300, 0]) shade_card(120, 80, "CORNER");
    color([0.3, 0.3, 0.3]) translate([0, 400, 0]) shade_card(200, 60, "1 ROW");
}
if (part == "parts_sheet") parts_sheet();
