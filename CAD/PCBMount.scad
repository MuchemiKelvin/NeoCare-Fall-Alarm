//====================================================
// NeoCare Fall Alarm V2
// PCBMount.scad
//====================================================

include <Parameters.scad>;

$fn = 80;

//----------------------------------------------------
// PCB Mount Frame
//----------------------------------------------------

module pm_pcb_frame(){

    difference(){

        cube([
            PCB_LENGTH,
            PCB_WIDTH,
            2
        ]);

        translate([2,2,-1])
        cube([
            PCB_LENGTH-4,
            PCB_WIDTH-4,
            4
        ]);
    }
}

module pm_pcb_post(x,y){

    translate([x,y,0])

    difference(){

        cylinder(
            d=PCB_STANDOFF_DIAMETER,
            h=PCB_STANDOFF_HEIGHT
        );

        cylinder(
            d=PCB_HOLE,
            h=PCB_STANDOFF_HEIGHT+1
        );

    }

}

//----------------------------------------------------
// PCB Assembly (frame, posts, MPU pocket, cable guides)
//----------------------------------------------------

module pcb_mount(){

    pm_pcb_frame();

    pm_pcb_post(4,4);
    pm_pcb_post(PCB_LENGTH-4,4);
    pm_pcb_post(4,PCB_WIDTH-4);
    pm_pcb_post(PCB_LENGTH-4,PCB_WIDTH-4);

    // MPU6050 Holder (near center of PCB)
    translate([
        PCB_LENGTH/2-MPU_LENGTH/2,
        PCB_WIDTH/2-MPU_WIDTH/2,
        PCB_STANDOFF_HEIGHT
    ])

    difference(){

        cube([
            MPU_LENGTH+2,
            MPU_WIDTH+2,
            3
        ]);

        translate([1,1,-1])

        cube([
            MPU_LENGTH,
            MPU_WIDTH,
            5
        ]);

    }

    // Cable Guides
    translate([5,25,1])
    cube([75,2,2]);

    translate([5,35,1])
    cube([75,2,2]);

}

//----------------------------------------------------
// Standalone preview / export
//----------------------------------------------------

pcb_mount();
