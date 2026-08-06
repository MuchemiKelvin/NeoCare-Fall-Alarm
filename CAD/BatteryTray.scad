//====================================================
// NeoCare Fall Alarm V2
// BatteryTray.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Battery Parameters
//----------------------------------------------------

BAT_CLEARANCE = 0.40;
TRAY_WALL = 1.8;
TRAY_HEIGHT = BATTERY_HEIGHT + 2;

SPRING_CLIP = 6;

//----------------------------------------------------
// Battery Tray (complete printable part)
//----------------------------------------------------

module battery_tray(){

    difference(){

        cube([
            BATTERY_LENGTH + (TRAY_WALL*2),
            BATTERY_WIDTH  + (TRAY_WALL*2),
            TRAY_HEIGHT
        ]);

        translate([
            TRAY_WALL,
            TRAY_WALL,
            1
        ])

        cube([
            BATTERY_LENGTH + BAT_CLEARANCE,
            BATTERY_WIDTH  + BAT_CLEARANCE,
            BATTERY_HEIGHT + 1
        ]);

        // Cable exit
        translate([
            BATTERY_LENGTH/2,
            -1,
            2
        ])

        cube([
            8,
            3,
            3
        ],center=true);

    }

    // Left clip
    translate([
        0,
        BATTERY_WIDTH/2,
        BATTERY_HEIGHT
    ])

    cube([
        TRAY_WALL,
        SPRING_CLIP,
        4
    ]);

    // Right clip
    translate([
        BATTERY_LENGTH + TRAY_WALL,
        BATTERY_WIDTH/2,
        BATTERY_HEIGHT
    ])

    cube([
        TRAY_WALL,
        SPRING_CLIP,
        4
    ]);

    // Mounting feet
    for(p=[
        [4,4],
        [BATTERY_LENGTH+2,4],
        [4,BATTERY_WIDTH+2],
        [BATTERY_LENGTH+2,BATTERY_WIDTH+2]
    ])

    translate([p[0],p[1],0])

    cylinder(
        d=6,
        h=2
    );

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

battery_tray();

//====================================================
// End BatteryTray.scad
//====================================================
