//====================================================
// NeoCare Fall Alarm V2
// TopHousing.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Rounded box that works when height < corner radius
//----------------------------------------------------

module th_rounded_body(len, wid, hgt, rad){

    r = min(rad, min(len, wid) / 2);

    hull(){
        for(x=[r, len-r])
        for(y=[r, wid-r])
            translate([x, y, 0])
                cylinder(r=r, h=hgt);
    }

}

//----------------------------------------------------
// Top Housing
//----------------------------------------------------

module top_housing(){

    difference(){

        // Outer shell
        th_rounded_body(
            HOUSING_LENGTH,
            HOUSING_WIDTH,
            TOP_HEIGHT,
            CORNER_RADIUS
        );

        // Internal cavity (open toward mating face at z=0)
        translate([WALL, WALL, -0.01])

        th_rounded_body(
            HOUSING_LENGTH-(WALL*2),
            HOUSING_WIDTH-(WALL*2),
            TOP_HEIGHT - WALL + 0.01,
            max(0.1, CORNER_RADIUS-WALL)
        );

        //------------------------------------------------
        // Speaker Grill
        //------------------------------------------------

        translate([
            HOUSING_LENGTH/2,
            18,
            0
        ])

        for(x=[-6,-3,0,3,6])
        for(y=[-6,-3,0,3,6])

        translate([x,y,-1])

        cylinder(
            d=1.6,
            h=TOP_HEIGHT+2
        );

        //------------------------------------------------
        // Microphone Port
        //------------------------------------------------

        translate([
            HOUSING_LENGTH/2+18,
            18,
            -1
        ])

        cylinder(
            d=2,
            h=TOP_HEIGHT+2
        );

        //------------------------------------------------
        // SOS Button
        //------------------------------------------------

        translate([
            HOUSING_LENGTH/2,
            HOUSING_WIDTH/2,
            -1
        ])

        cylinder(
            d=10,
            h=TOP_HEIGHT+2
        );

        //------------------------------------------------
        // LED
        //------------------------------------------------

        translate([
            HOUSING_LENGTH/2,
            HOUSING_WIDTH-14,
            -1
        ])

        cylinder(
            d=LED_DIAMETER,
            h=TOP_HEIGHT+2
        );

    }

    //----------------------------------------------------
    // Lanyard Loop
    //----------------------------------------------------

    translate([
        HOUSING_LENGTH/2,
        HOUSING_WIDTH+3,
        0
    ])

    difference(){

        hull(){

            cylinder(d=12,h=TOP_HEIGHT);

            translate([0,8,0])

            cylinder(d=12,h=TOP_HEIGHT);

        }

        translate([0,4,-1])

        hull(){

            cylinder(d=6,h=TOP_HEIGHT+2);

            translate([0,4,0])

            cylinder(d=6,h=TOP_HEIGHT+2);

        }

    }

    //----------------------------------------------------
    // Alignment Pins
    //----------------------------------------------------

    for(x=[15,HOUSING_LENGTH-15])
    for(y=[15,HOUSING_WIDTH-15])

    translate([x,y,TOP_HEIGHT-2])

    cylinder(
        d=4,
        h=2
    );

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

top_housing();
