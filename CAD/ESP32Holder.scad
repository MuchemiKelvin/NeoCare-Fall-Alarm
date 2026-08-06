//====================================================
// NeoCare Fall Alarm V2
// ESP32Holder.scad
// ESP32-WROVER-B Retention Module
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// Parameters
//----------------------------------------------------

ESP_CLEARANCE = 0.35;
ESP_WALL = 2.0;
ESP_BASE = 2.0;
ESP_CLIP_HEIGHT = 4.0;
ESP_CLIP_WIDTH = 5.0;

//----------------------------------------------------
// ESP32 Holder (complete printable part)
//----------------------------------------------------

module esp32_holder(){

    ow = ESP32_LENGTH + ESP_WALL*2;
    od = ESP32_WIDTH + ESP_WALL*2;

    difference(){

        union(){

            cube([ow, od, ESP_BASE + 3]);

            // Side clips (overlap into walls)
            translate([-0.01, od/2 - ESP_CLIP_WIDTH/2, ESP_BASE])
                cube([ESP_WALL + 0.01, ESP_CLIP_WIDTH, ESP_CLIP_HEIGHT]);

            translate([ow - ESP_WALL, od/2 - ESP_CLIP_WIDTH/2, ESP_BASE])
                cube([ESP_WALL + 0.01, ESP_CLIP_WIDTH, ESP_CLIP_HEIGHT]);

            // Front / rear stops
            translate([ESP_WALL - 0.01, -0.01, ESP_BASE])
                cube([ESP32_LENGTH + 0.02, ESP_WALL + 0.01, 3]);

            translate([ESP_WALL - 0.01, od - ESP_WALL, ESP_BASE])
                cube([ESP32_LENGTH + 0.02, ESP_WALL + 0.01, 3]);

            // Mount bosses (overlap into base)
            for(p=[
                [5,5],
                [ow-5,5],
                [5,od-5],
                [ow-5,od-5]
            ])
                translate([p[0], p[1], -0.01])
                    cylinder(d=6, h=ESP_BASE + 2.01);

        }

        // Module pocket
        translate([ESP_WALL, ESP_WALL, ESP_BASE])
            cube([
                ESP32_LENGTH + ESP_CLEARANCE,
                ESP32_WIDTH + ESP_CLEARANCE,
                6
            ]);

        // Cable opening
        translate([ow/2, -0.01, ESP_BASE + 1.5])
            cube([12, ESP_WALL + 0.5, 3], center=true);

        // Screw holes through bosses
        for(p=[
            [5,5],
            [ow-5,5],
            [5,od-5],
            [ow-5,od-5]
        ])
            translate([p[0], p[1], -0.02])
                cylinder(d=2.2, h=ESP_BASE + 3);

    }

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

esp32_holder();

//====================================================
// End ESP32Holder.scad
//====================================================
