//====================================================
// NeoCare Fall Alarm V2
// BottomHousing.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Rounded Housing
//----------------------------------------------------

module bh_rounded_body(len,wid,hgt,rad){

    r = min(rad, min(len, wid) / 2);

    hull(){
        for(x=[r, len-r])
        for(y=[r, wid-r])
            translate([x, y, 0])
                cylinder(r=r, h=hgt);
    }

}

module bh_pcb_post(x,y){

    translate([x,y,WALL])

    difference(){

        cylinder(

            d=PCB_STANDOFF_DIAMETER,
            h=PCB_STANDOFF_HEIGHT+3

        );

        cylinder(

            d=PCB_HOLE,
            h=PCB_STANDOFF_HEIGHT+5

        );

    }

}

module bh_insert_post(x,y){

    translate([x,y,WALL])

    difference(){

        cylinder(d=8,h=8);

        cylinder(d=HEAT_INSERT,h=10);

    }

}

//----------------------------------------------------
// Bottom Housing
//----------------------------------------------------

module bottom_housing(){

    difference(){

        //------------------------------------------------
        // Outside
        //------------------------------------------------

        bh_rounded_body(
            HOUSING_LENGTH,
            HOUSING_WIDTH,
            BOTTOM_HEIGHT,
            CORNER_RADIUS
        );

        //------------------------------------------------
        // Hollow Interior
        //------------------------------------------------

        translate([WALL,WALL,WALL])

        bh_rounded_body(

            HOUSING_LENGTH-(WALL*2),
            HOUSING_WIDTH-(WALL*2),
            BOTTOM_HEIGHT,

            CORNER_RADIUS-WALL

        );

        //------------------------------------------------
        // USB-C Opening
        //------------------------------------------------

        translate([

            HOUSING_LENGTH/2,
            -1,
            8

        ])

        cube([

            USB_OPENING_WIDTH,
            WALL+3,
            USB_OPENING_HEIGHT

        ],center=true);

        //------------------------------------------------
        // Recessed screw heads (underside)
        //------------------------------------------------

        for(p=[
            [15,15],
            [HOUSING_LENGTH-15,15],
            [15,HOUSING_WIDTH-15],
            [HOUSING_LENGTH-15,HOUSING_WIDTH-15]
        ])

        translate([p[0],p[1],-0.01])

        cylinder(d=SCREW_HEAD+0.4,h=1.6);

    }

    //----------------------------------------------------
    // PCB Mount Posts
    //----------------------------------------------------

    bh_pcb_post(18,18);
    bh_pcb_post(HOUSING_LENGTH-18,18);
    bh_pcb_post(18,HOUSING_WIDTH-18);
    bh_pcb_post(HOUSING_LENGTH-18,HOUSING_WIDTH-18);

    //----------------------------------------------------
    // Battery Tray
    //----------------------------------------------------

    translate([

        HOUSING_LENGTH/2-BATTERY_LENGTH/2,
        HOUSING_WIDTH/2-BATTERY_WIDTH/2,
        WALL

    ])

    difference(){

        cube([

            BATTERY_LENGTH,
            BATTERY_WIDTH,
            BATTERY_HEIGHT+1

        ]);

        translate([

            WALL,
            WALL,
            WALL

        ])

        cube([

            BATTERY_LENGTH-(WALL*2),
            BATTERY_WIDTH-(WALL*2),
            BATTERY_HEIGHT+2

        ]);

    }

    //----------------------------------------------------
    // GPS Pocket
    //----------------------------------------------------

    translate([

        HOUSING_LENGTH/2-GPS_LENGTH/2,
        8,
        WALL

    ])

    cube([

        GPS_LENGTH,
        GPS_WIDTH,
        2

    ]);

    //----------------------------------------------------
    // USB-C Support
    //----------------------------------------------------

    translate([

        HOUSING_LENGTH/2-12,
        4,
        WALL

    ])

    cube([24,10,5]);

    //----------------------------------------------------
    // Heat Insert Bosses
    //----------------------------------------------------

    bh_insert_post(15,15);
    bh_insert_post(HOUSING_LENGTH-15,15);
    bh_insert_post(15,HOUSING_WIDTH-15);
    bh_insert_post(HOUSING_LENGTH-15,HOUSING_WIDTH-15);

    //----------------------------------------------------
    // Alignment Pins
    //----------------------------------------------------

    for(x=[18,HOUSING_LENGTH-18])
    for(y=[18,HOUSING_WIDTH-18])

    translate([x,y,BOTTOM_HEIGHT-2])

    cylinder(d=3,h=2);

    //----------------------------------------------------
    // Cable Channels
    //----------------------------------------------------

    translate([20,35,WALL])

    cube([70,3,2]);

    translate([20,42,WALL])

    cube([70,3,2]);

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

bottom_housing();

//====================================================
// End BottomHousing.scad
//====================================================
