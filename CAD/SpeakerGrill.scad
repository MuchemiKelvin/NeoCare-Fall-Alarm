//====================================================
// NeoCare Fall Alarm V2
// SpeakerGrill.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

GRILL_DIAMETER = 28;

HOLE = 1.8;
SPACING = 3.2;

RING = 2.0;
THICKNESS = 2.0;

//----------------------------------------------------
// Speaker Grill (complete printable part)
//----------------------------------------------------

module speaker_grill(){

    difference(){

        // Outside Ring

        cylinder(
            d=GRILL_DIAMETER,
            h=THICKNESS
        );

        // Centre Opening

        cylinder(
            d=SPEAKER_DIAMETER,
            h=THICKNESS+1
        );

        // Honeycomb Holes

        for(x=[-9,-6,-3,0,3,6,9])
        for(y=[-9,-6,-3,0,3,6,9])

        if(sqrt(x*x+y*y)<8.8)

        translate([x,y,-1])

        cylinder(
            d=HOLE,
            h=THICKNESS+2
        );

    }

    // Support ring
    translate([0,0,-3])

    difference(){

        cylinder(
            d=24,
            h=3
        );

        cylinder(
            d=20,
            h=4
        );

    }

    // Mount posts
    for(p=[
        [-13,-13],
        [13,-13],
        [-13,13],
        [13,13]
    ])

    translate([p[0],p[1],0])

    difference(){

        cylinder(
            d=6,
            h=4
        );

        cylinder(
            d=2.2,
            h=5
        );

    }

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

speaker_grill();

//====================================================
// End SpeakerGrill.scad
//====================================================
