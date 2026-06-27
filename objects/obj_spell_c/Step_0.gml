// Inherit the parent event
event_inherited();

/*

for (var _i = 0; _i < 1; _i += 0.01) {
	var _partPos = (animationProgress - animationTime/2 + _i) * animationSize
	var _x = truex + lengthdir_x(_partPos,animationAngle)
	var _y = truey + lengthdir_y(_partPos,animationAngle)
	part_particles_create(global.ParticleSystem,_x,_y,global.ParticleTypeCleave,1);
}

if animationProgress >= animationTime {
	instance_destroy();
}
animationProgress++;

*/