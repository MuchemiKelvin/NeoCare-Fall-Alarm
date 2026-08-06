//====================================================
// NeoCare Fall Alarm V2
// SIM800Holder.scad
// SIM800L Retention Module
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

SIM_CLEARANCE = 0.35;
SIM_WALL = 2.0;
SIM_BASE = 2.0;
SIM_CLIP_HEIGHT = 4.0;
SIM_CLIP_WIDTH = 5.0;

//----------------------------------------------------
// SIM800 Holder (complete printable part)
//----------------------------------------------------

module sim800_holder(){

    ow = SIM800_LENGTH + SIM_WALL*2;
    od = SIM800_WIDTH + SIM_WALL*2;

    difference(){

        union(){

            cube([ow, od, SIM_BASE + 3]);

            translate([-0.01, od/2 - SIM_CLIP_WIDTH/2, SIM_BASE])
                cube([SIM_WALL + 0.01, SIM_CLIP_WIDTH, SIM_CLIP_HEIGHT]);

            translate([ow - SIM_WALL, od/2 - SIM_CLIP_WIDTH/2, SIM_BASE])
                cube([SIM_WALL + 0.01, SIM_CLIP_WIDTH, SIM_CLIP_HEIGHT]);

            translate([SIM_WALL - 0.01, -0.01, SIM_BASE])
                cube([SIM800_LENGTH + 0.02, SIM_WALL + 0.01, 3]);

            translate([SIM_WALL - 0.01, od - SIM_WALL, SIM_BASE])
                cube([SIM800_LENGTH + 0.02, SIM_WALL + 0.01, 3]);

            for(p=[
                [5,5],
                [ow-5,5],
                [5,od-5],
                [ow-5,od-5]
            ])
                translate([p[0], p[1], -0.01])
                    cylinder(d=6, h=SIM_BASE + 2.01);

        }

        translate([SIM_WALL, SIM_WALL, SIM_BASE])
            cube([
                SIM800_LENGTH + SIM_CLEARANCE,
                SIM800_WIDTH + SIM_CLEARANCE,
                6
            ]);

        translate([ow/2, -0.01, SIM_BASE + 1.5])
            cube([12, SIM_WALL + 0.5, 3], center=true);

        for(p=[
            [5,5],
            [ow-5,5],
            [5,od-5],
            [ow-5,od-5]
        ])
            translate([p[0], p[1], -0.02])
                cylinder(d=2.2, h=SIM_BASE + 3);

    }

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

sim800_holder();

//====================================================
// End SIM800Holder.scad
//====================================================
