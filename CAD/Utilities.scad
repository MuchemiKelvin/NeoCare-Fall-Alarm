//====================================================
// NeoCare Fall Alarm V2
// Utilities.scad
// Shared Utility Modules
//====================================================

$fn = 80;

//----------------------------------------------------
// Rounded Box
//----------------------------------------------------

module rounded_box(length,width,height,radius){

    minkowski(){

        cube([
            length-(radius*2),
            width-(radius*2),
            height-radius
        ]);

        cylinder(
            r=radius,
            h=radius
        );

    }

}

//----------------------------------------------------
// Rounded Cube
//----------------------------------------------------

module rounded_cube(x,y,z,r){

    minkowski(){

        cube([
            x-(r*2),
            y-(r*2),
            z-r
        ]);

        cylinder(
            r=r,
            h=r
        );

    }

}

//----------------------------------------------------
// Screw Boss
//----------------------------------------------------

module screw_boss(
    outer_d=6,
    hole_d=2.2,
    height=8
){

    difference(){

        cylinder(
            d=outer_d,
            h=height
        );

        cylinder(
            d=hole_d,
            h=height+1
        );

    }

}

//----------------------------------------------------
// Heat Insert Boss
//----------------------------------------------------

module heat_insert_boss(
    outer_d=8,
    insert_d=3.5,
    height=8
){

    difference(){

        cylinder(
            d=outer_d,
            h=height
        );

        cylinder(
            d=insert_d,
            h=height+1
        );

    }

}

//----------------------------------------------------
// Alignment Pin
//----------------------------------------------------

module alignment_pin(
    d=3,
    h=4
){

    cylinder(
        d=d,
        h=h
    );

}

//----------------------------------------------------
// Alignment Socket
//----------------------------------------------------

module alignment_socket(
    d=3.3,
    h=4
){

    cylinder(
        d=d,
        h=h
    );

}

//----------------------------------------------------
// Cable Channel
//----------------------------------------------------

module cable_channel(
    length=20,
    width=3,
    height=2
){

    cube([
        length,
        width,
        height
    ]);

}

//----------------------------------------------------
// PCB Standoff
//----------------------------------------------------

module pcb_standoff(
    post_d=8,
    hole_d=4,
    height=3.5
){

    difference(){

        cylinder(
            d=post_d,
            h=height
        );

        cylinder(
            d=hole_d,
            h=height+1
        );

    }

}

//----------------------------------------------------
// Vent Hole
//----------------------------------------------------

module vent_hole(
    diameter=2,
    height=3
){

    cylinder(
        d=diameter,
        h=height
    );

}

//----------------------------------------------------
// Speaker Grid
//----------------------------------------------------

module speaker_pattern(
    hole_d=1.8,
    spacing=3,
    rows=5
){

    for(x=[-rows:rows])
    for(y=[-rows:rows])

        if(sqrt(x*x+y*y)<rows)

            translate([
                x*spacing,
                y*spacing,
                0
            ])

            vent_hole(
                hole_d,
                5
            );

}

//----------------------------------------------------
// Mounting Post
//----------------------------------------------------

module mounting_post(
    diameter=6,
    height=5
){

    cylinder(
        d=diameter,
        h=height
    );

}

//====================================================
// End Utilities.scad
//====================================================