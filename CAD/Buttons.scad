//====================================================
// NeoCare Fall Alarm V2
// Buttons.scad
//====================================================

include <Parameters.scad>;

$fn=80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

BUTTON_CLEARANCE = 0.25;

SOS_D = SOS_BUTTON + 0; // use Config 7 mm footprint (+ cap flare below)
SOS_CAP_D = 12;
SOS_BTN_HEIGHT = SOS_HEIGHT;

SIDE_LENGTH = SIDE_BUTTON_LENGTH;
SIDE_WIDTH = SIDE_BUTTON_WIDTH;
SIDE_HEIGHT = SIDE_BUTTON_HEIGHT;

TOP_RADIUS = 1.5;

//----------------------------------------------------
// Rounded Cube
//----------------------------------------------------

module btn_rounded_cube(x,y,z,r){

    minkowski(){

        cube([x-2*r,y-2*r,z-r]);

        cylinder(r=r,h=r);

    }

}

//----------------------------------------------------
// SOS Button
//----------------------------------------------------

module sos_button(){

    union(){

        cylinder(
            d=SOS_CAP_D,
            h=SOS_BTN_HEIGHT-2
        );

        translate([0,0,SOS_BTN_HEIGHT-2])

        cylinder(
            d1=SOS_CAP_D,
            d2=SOS_CAP_D-1.2,
            h=2
        );

    }

}

//----------------------------------------------------
// Side Button
//----------------------------------------------------

module side_button(length=SIDE_LENGTH){

    btn_rounded_cube(
        length,
        SIDE_WIDTH,
        SIDE_HEIGHT,
        TOP_RADIUS
    );

}

//----------------------------------------------------
// Power Button
//----------------------------------------------------

module power_button(){

    side_button();

}

//----------------------------------------------------
// Cancel Button
//----------------------------------------------------

module cancel_button(){

    side_button();

}

//----------------------------------------------------
// Standalone layout preview / export
//----------------------------------------------------

translate([-18,0,0])
sos_button();

translate([10,-10,0])
power_button();

translate([10,10,0])
cancel_button();

//====================================================
// End Buttons.scad
//====================================================
