$fn = 64;

// general variables that don't change between rings
thickness = 1.6;
sectionHeight = 30;
angle = 20;
wallSeparation = 0.4;

// module to make a single ring
module cone(radius) {    
    offset = tan(angle) * sectionHeight;
        
    rotate_extrude() {
        polygon(points=[
            [radius, sectionHeight],                // A
            [radius + thickness, sectionHeight],    // B
            [radius + offset + thickness, 0],       // D
            [radius + offset, 0]                    // C
        ]);
    }
}

// module to make a sequence of rings
module cones(startingDia, heightOverlap, numRings) {
    
    startRadius = startingDia / 2;
    extraOffset = tan(angle) * (sectionHeight - heightOverlap);
    totalOffset = thickness + wallSeparation + extraOffset;
    
    for (i=[0:numRings-1]) {
      cone(startRadius + (i * totalOffset));
    }

}

cones(20, 10, 4);