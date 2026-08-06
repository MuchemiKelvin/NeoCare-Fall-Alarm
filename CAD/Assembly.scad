//====================================================
// NeoCare Fall Alarm V2
// Assembly.scad
// Complete Prototype Assembly
//====================================================

include <Parameters.scad>;

use <Utilities.scad>;
use <TopHousing.scad>;
use <BottomHousing.scad>;
use <PCBMount.scad>;
use <BatteryTray.scad>;
use <GPSHolder.scad>;
use <ESP32Holder.scad>;
use <SIM800Holder.scad>;
use <USBCHolder.scad>;
use <SpeakerGrill.scad>;
use <Buttons.scad>;

//----------------------------------------------------
// Top Housing
//----------------------------------------------------

translate([0,0,BOTTOM_HEIGHT])
top_housing();

//----------------------------------------------------
// Bottom Housing
//----------------------------------------------------

translate([0,0,0])
bottom_housing();

//----------------------------------------------------
// PCB Assembly
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-PCB_LENGTH)/2,
    (HOUSING_WIDTH-PCB_WIDTH)/2,
    WALL+PCB_STANDOFF_HEIGHT
])
pcb_mount();

//----------------------------------------------------
// Battery Tray
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-BATTERY_LENGTH)/2,
    (HOUSING_WIDTH-BATTERY_WIDTH)/2,
    WALL
])
battery_tray();

//----------------------------------------------------
// ESP32 Holder
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-ESP32_LENGTH)/2,
    HOUSING_WIDTH-35,
    WALL+PCB_STANDOFF_HEIGHT
])
esp32_holder();

//----------------------------------------------------
// SIM800 Holder
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-SIM800_LENGTH)/2,
    12,
    WALL+PCB_STANDOFF_HEIGHT
])
sim800_holder();

//----------------------------------------------------
// GPS Holder
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-GPS_LENGTH)/2,
    8,
    WALL
])
gps_holder();

//----------------------------------------------------
// USB-C Holder
//----------------------------------------------------

translate([
    (HOUSING_LENGTH-USB_BOARD_LENGTH)/2,
    2,
    WALL
])
usb_holder();

//----------------------------------------------------
// Speaker Grill
//----------------------------------------------------

translate([
    HOUSING_LENGTH/2,
    18,
    BOTTOM_HEIGHT+TOP_HEIGHT-2
])
speaker_grill();

//----------------------------------------------------
// SOS Button
//----------------------------------------------------

translate([
    HOUSING_LENGTH/2,
    HOUSING_WIDTH/2,
    BOTTOM_HEIGHT+TOP_HEIGHT-4
])
sos_button();

//----------------------------------------------------
// Power Button
//----------------------------------------------------

translate([
    0,
    HOUSING_WIDTH/2,
    BOTTOM_HEIGHT+6
])
rotate([0,90,0])
power_button();

//----------------------------------------------------
// Cancel Button
//----------------------------------------------------

translate([
    HOUSING_LENGTH,
    HOUSING_WIDTH/2,
    BOTTOM_HEIGHT+6
])
rotate([0,-90,0])
cancel_button();

//====================================================
// End Assembly.scad
//====================================================
