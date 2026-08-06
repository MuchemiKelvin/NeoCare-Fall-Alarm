//====================================================
// NeoCare Fall Alarm V2
// USBCHolder.scad
// TP4056 USB-C Mount
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

USB_CLEARANCE = 0.30;
USB_WALL = 2.0;
USB_BASE = 2.0;

CLIP_WIDTH = 5;
CLIP_HEIGHT = 4;

USB_PORT_WIDTH = 15;
USB_PORT_HEIGHT = 6;

//----------------------------------------------------
// USB-C Holder (complete printable part)
//----------------------------------------------------

module usb_holder(){

    ow = USB_BOARD_LENGTH + USB_WALL*2;
    od = USB_BOARD_WIDTH + USB_WALL*2;

    difference(){

        union(){

            cube([ow, od, USB_BASE + 3]);

            translate([-0.01, od/2 - CLIP_WIDTH/2, USB_BASE])
                cube([USB_WALL + 0.01, CLIP_WIDTH, CLIP_HEIGHT]);

            translate([ow - USB_WALL, od/2 - CLIP_WIDTH/2, USB_BASE])
                cube([USB_WALL + 0.01, CLIP_WIDTH, CLIP_HEIGHT]);

            translate([USB_WALL - 0.01, -0.01, USB_BASE])
                cube([USB_BOARD_LENGTH + 0.02, USB_WALL + 0.01, 3]);

            translate([USB_WALL - 0.01, od - USB_WALL, USB_BASE])
                cube([USB_BOARD_LENGTH + 0.02, USB_WALL + 0.01, 3]);

            // Cable guide (overlaps rear wall)
            translate([ow/2 - 4, od - 0.01, USB_BASE])
                cube([8, 8, 2]);

            for(p=[
                [5,5],
                [ow-5,5],
                [5,od-5],
                [ow-5,od-5]
            ])
                translate([p[0], p[1], -0.01])
                    cylinder(d=6, h=USB_BASE + 2.01);

        }

        translate([USB_WALL, USB_WALL, USB_BASE])
            cube([
                USB_BOARD_LENGTH + USB_CLEARANCE,
                USB_BOARD_WIDTH + USB_CLEARANCE,
                5
            ]);

        translate([ow/2, -0.01, USB_BASE + 2])
            cube([USB_PORT_WIDTH, USB_WALL + 1, USB_PORT_HEIGHT], center=true);

        for(p=[
            [5,5],
            [ow-5,5],
            [5,od-5],
            [ow-5,od-5]
        ])
            translate([p[0], p[1], -0.02])
                cylinder(d=2.2, h=USB_BASE + 3);

    }

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

usb_holder();

//====================================================
// End USBCHolder.scad
//====================================================
