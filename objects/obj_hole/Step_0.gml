if random(1) < 0.2 {
	part_particles_create(global.ParticleSystem,x+random_range(-8,8),y,global.ParticleTypeFire, 1);
}

if lifespan == 0 {
	instance_destroy();
}

lifespan --;