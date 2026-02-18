// iDotMatrix 64x64 mounting bracket
//
// A flexible mounting bracket for the iDotMatrix display.
// The unit has 2 screw mounting holes vertically aligned.
// This design accomdates direct wall attachment of the bracket
// with screw holes, and then the display hangs on the hole_catches.
// Alternatively there are arms with holes that can we used for
// a string/wire hanging method.
//
// Product link:
//   https://www.amazon.com/iDotMatrix-Programmable-Creative-Animations-Accessories/dp/B0DKP2CTP6
// Specs:
//   https://manuals.plus/asin/B0CGJ57Y9M

// TODO:
//  - some sort of magnet version
//  - VESA adapter

$screw_d = 4.5;  // sized for a #6 wood screw, 3.55mm shaft, 7.14mm head
$screw_d2 = 8.5; // sized for a #6 wood screw, 3.55mm shaft, 7.14mm head

$top_hole = 7.6;      // 8.4 actual
$top_hole_slot = 4.5; // 5 actual

$bottom_hole = 9.5;      // 10 actual;
$bottom_hole_slot = 7.0; // 7.25 actual

$hole_spacing = 80;
$hole_to_top = 85;

$backplane_thick = 3;
$backplane_w = 20;

module hole_catches() {
    translate([ 0, 0, 0 ]) {
        cylinder(h = 3, d = $bottom_hole_slot);
        translate([ 0, 0, 3 ]) cylinder(h = 2, d = $bottom_hole);

        translate([ 0, $hole_spacing, 0 ])
        {
            cylinder(h = 3, d = $top_hole_slot);
            translate([ 0, 0, 3 ]) cylinder(h = 2, d = $top_hole);
        }
    }
}

module screw_hole() {
    // #6-#8 Imperial Wood Screw
    th = $backplane_thick;

    translate([ 0, 0, 1 ]) union() {
        // screw shaft
        cylinder(h = th + 2, d = $screw_d, center = true, $fn = 20);
        // countersink screw head space
        translate([ 0, 0, .55 ])
            cylinder(h = 1.5, d1 = $screw_d, d2 = $screw_d2, $fn = 20);
    }
}

module arms() {
    translate([ 0, $hole_spacing + $hole_to_top - $bottom_hole, 0 ])
        difference() {
        scale([ .8, 1, 1 ]) difference() {
            cylinder(h = $backplane_thick, r = $hole_to_top / 2, center = true);
            translate([ 0, 5, 0 ]) scale([ .7, .8, 1 ]) cylinder(
                h = $backplane_thick + 6, r = $hole_to_top / 2, center = true);
            translate([ 0, $hole_to_top / 2, 0 ]) cube(
                [ $hole_to_top + 6, $hole_to_top + 6, $backplane_thick + 6 ],
                center = true);
        }
        // arm string holes
        translate([ $hole_spacing / 3 + .5, -$bottom_hole, 0 ])
            cylinder(h = $backplane_thick * 2, d = 6, center = true);

        translate([ -$hole_spacing / 3 - .5, -$bottom_hole, 0 ])
            cylinder(h = $backplane_thick * 2, d = 6, center = true);
    }
}

module backplane_cut() {
    scale([ .4, 1.5, 1 ]) 
    cylinder(h = $backplane_thick + 5, r = $hole_spacing / 6, center = true);
}

module backplane(extend=false) {
    translate([ 0, 0, -$backplane_thick / 2 ]) {
        difference() {
            union() {
                arms();
                translate([ 0, $hole_spacing / 2, 0 ]) cube(
                    [ $backplane_w, $hole_spacing * 1.4, $backplane_thick ],
                    center = true);
                // this is for just my bookshelf situation
                if (extend) {
                translate([ 0, $hole_spacing * 3 / 2 + $bottom_hole, 0 ])
                    cube([ $backplane_w, $hole_to_top, $backplane_thick ],
                         center = true);
                }
                else {
                    // this is for standard string arms
                    translate([0,$hole_spacing , 0]) cube([$backplane_w, $hole_to_top , $backplane_thick], center=true);
                }
            }
            translate([ -$backplane_w / 3 * 2, $hole_spacing / 3, 0 ])
                backplane_cut();
            translate([ $backplane_w / 3 * 2, $hole_spacing / 3, 0 ])
                backplane_cut();

            // bottom screw slot
            translate([ 0, -$bottom_hole, -$backplane_thick / 2 ]) screw_hole();
            translate([ -2, -$bottom_hole, -$backplane_thick / 2 ])
                screw_hole();
            translate([ 2, -$bottom_hole, -$backplane_thick / 2 ]) screw_hole();
            // top screw hole
            translate(
                [ 0, $hole_spacing + $bottom_hole, -$backplane_thick / 2 ])
                screw_hole();
            // this is for just my bookshelf situation
            if (extend) {
              translate([ 0, $hole_spacing * 2, -$backplane_thick / 2 ])
                screw_hole();
            }
        }
    }
}

backplane(extend=false);
hole_catches();
