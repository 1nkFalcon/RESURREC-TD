if !instance_exists(target) instance_destroy();
else {
	if animationProgress < 60 {
		y -= 20;
		image_angle = 90;
	} else {
		x = target.x;
		y = target.y - (120 - animationProgress) * 20;
		depth = target.depth;
		image_angle = -90;
	}

	part_particles_create(global.ParticleSystem,x,y,global.ParticleTypeTrail, 2);

	if animationProgress >= 120 {
		target.hp -= 10;
		part_particles_create(global.ParticleSystem,x,y,global.ParticleTypeExplosion, 100);
		audio_play_sound(snd_tower_d_b,0,false,,,PITCH);
		instance_destroy();
	}

	animationProgress ++;
}