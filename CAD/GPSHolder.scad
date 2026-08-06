//====================================================
// NeoCare Fall Alarm V2
// GPSHolder.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

GPS_CLEARANCE = 0.40;
GPS_WALL = 2.0;
GPS_BASE = 2.0;
GPS_CLIP = 4.0;

//----------------------------------------------------
// GPS Holder (complete printable part)
//----------------------------------------------------

module gps_holder(){

    ow = GPS_LENGTH + GPS_WALL*2;
    od = GPS_WIDTH + GPS_WALL*2;

    difference(){

        union(){

            cube([ow, od, GPS_BASE + 3]);

            translate([-0.01, od/2 - GPS_CLIP/2, GPS_BASE])
                cube([GPS_WALL + 0.01, GPS_CLIP, 5]);

            translate([ow - GPS_WALL, od/2 - GPS_CLIP/2, GPS_BASE])
                cube([GPS_WALL + 0.01, GPS_CLIP, 5]);

            for(p=[
                [5,5],
                [ow-5,5],
                [5,od-5],
                [ow-5,od-5]
            ])
                translate([p[0], p[1], -0.01])
                    cylinder(d=6, h=GPS_BASE + 2.01);

        }

        translate([GPS_WALL, GPS_WALL, GPS_BASE])
            cube([
                GPS_LENGTH + GPS_CLEARANCE,
                GPS_WIDTH + GPS_CLEARANCE,
                5
            ]);

        translate([ow/2, -0.01, GPS_BASE + 1.5])
            cube([10, GPS_WALL + 0.5, 3], center=true);

        for(p=[
            [5,5],
            [ow-5,5],
            [5,od-5],
            [ow-5,od-5]
        ])
            translate([p[0], p[1], -0.02])
                cylinder(d=2.2, h=GPS_BASE + 3);

    }

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

gps_holder();
