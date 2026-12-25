// Based on Alpha RV16 dimensions

tolerance = 0.3;
$fn = $preview ? 20 : 100;

module pot_rv16() {
    // The parts overlap a little instead of sharing faces, so that they
    // don't flicker in the preview. The overlaps are inside the next part,
    // so the shape is the same.
    translate([0, 0, -0.25])
    cylinder(r = 3.5 + tolerance, h = 8.25);
    
    translate([0, 0, -0.75])
    cylinder(r = 5.9 + tolerance, h = 0.75);
       
    translate([0, 0, -10.5])
    linear_extrude(height = 10)
    union() {
        translate([-8, -14])
        square([16, 14]);
        
        circle(r = 9.5 + tolerance);
    }
}

pot_alpha_16mm();
