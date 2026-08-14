// AS7265x Triad Spectral Sensor Enclosure
// Dimensions in mm 
$fn=60;

// Board dimensions
pcb_width = 35.56; 
pcb_length = 40.64; 
pcb_thick = 1.6;
mount_hole_d = 2.5; 

// Enclosure settings (FOR 15MM FOCAL DISTANCE)
wall_thick = 2.0;
internal_height = 21.1; // Increased to create the correct gap
clearance = 1.6;
base_height = internal_height + wall_thick;

module board_mounts() {
    standoff_d = 6.5;   // Support M3 screws without splitting
    pilot_hole_d = 2.8; // Sized for M3 threads to securely tap into PLA/PETG
    
    difference() {
        // Create the wide posts
        union() {
            translate([7.62, 2.54, 0]) cylinder(d=standoff_d, h=5);
            translate([27.94, 2.54, 0]) cylinder(d=standoff_d, h=5);
            translate([7.62, 38.10, 0]) cylinder(d=standoff_d, h=5);
            translate([27.94, 38.10, 0]) cylinder(d=standoff_d, h=5);
        }
        // Subtract the screw holes out of the center
        // Height is slightly taller (6) to ensure a clean cutout
        union() {
            translate([7.62, 2.54, 0]) cylinder(d=pilot_hole_d, h=6);
            translate([27.94, 2.54, 0]) cylinder(d=pilot_hole_d, h=6);
            translate([7.62, 38.10, 0]) cylinder(d=pilot_hole_d, h=6);
            translate([27.94, 38.10, 0]) cylinder(d=pilot_hole_d, h=6);
        }
    }
}

module enclosure_base() {
    difference() {
        // Main Body
        cube([pcb_width + 2*wall_thick + clearance, 
              pcb_length + 2*wall_thick + clearance, 
              base_height], center=true);
        
        // Internal Cavity
        translate([0, 0, wall_thick/2])
            cube([pcb_width + clearance, 
                  pcb_length + clearance, 
                  internal_height + 0.1], center=true);
        
    // Qwiic Connector Hole (Right Side)
    translate([(pcb_width + clearance)/2 + wall_thick/2, -2, -base_height/2 + wall_thick + 8.6])
        cube([wall_thick + 2, 8, 4], center=true);
    }
    // Add mounting posts
    translate([-pcb_width/2, -pcb_length/2, -base_height/2 + wall_thick])
        board_mounts();
}

module enclosure_lid() {
    lid_thick = 3.0;
    aperture_d = 28.0; 
    
    lip_height = 2.0;
    lip_wall_thick = 2.0;
    
    // Top Plate
    translate([0, 0, internal_height/2 + lid_thick/2 + wall_thick])
    difference() {
        cube([pcb_width + 2*wall_thick + clearance, 
              pcb_length + 2*wall_thick + clearance, 
              lid_thick], center=true);
        
        // Sensor/Sample Aperture
        cylinder(d=aperture_d, h=lid_thick+1, center=true);
    }
    
    // Raised Alignment Lip (On top of the lid)
    translate([0, 0, internal_height/2 + lid_thick + wall_thick + lip_height/2])
    difference() {
        // Outer diameter of the lip
        cylinder(d=aperture_d + (lip_wall_thick * 2), h=lip_height, center=true);
        // Inner diameter perfectly matches the aperture
        cylinder(d=aperture_d, h=lip_height + 1, center=true);
    }
    
    // Friction fit lip (Underside)
    translate([0, 0, internal_height/2 + wall_thick])
    difference() {
        cube([pcb_width + clearance - 0.1, 
              pcb_length + clearance - 0.1, 
              4], center=true);
        cube([pcb_width + clearance - 2*wall_thick, 
              pcb_length + clearance - 2*wall_thick, 
              5], center=true);
    }
}

// Render components
translate([0, 0, 0]) enclosure_base();
translate([0, 0, 20]) enclosure_lid(); // Moved up for view