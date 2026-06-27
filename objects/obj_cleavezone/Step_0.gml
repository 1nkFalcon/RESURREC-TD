if abs(lifespan) <= 4 {
	part_particles_create(global.ParticleSystem,x+random_range(-8,8),y,global.ParticleTypeCleave, 1);
	image_alpha = 1;
} else {
	image_alpha = 0;
}

if lifespan < -4 {
	instance_destroy();
}

lifespan --;