var _inst = instance_place(x,y,obj_enemy);

part_particles_create(global.ParticleSystem,x,y,global.ParticleTypeTrail, 1);

if instance_exists(_inst) {
	_inst.hp --;
	instance_destroy();
}

if lifespan == 0 {
	instance_destroy();
}

lifespan --;