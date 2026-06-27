if !instance_exists(target) {
	if targetx == -1 && targety == -1 {
		destroyed = true;
		instance_destroy();
	} else {
		var _newTarget = instance_nearest(targetx,targety,obj_enemy);
		if point_distance(targetx,targety,_newTarget.x,_newTarget.y) < 64 {
			target = _newTarget
		} else {
			destroyed = true;
			instance_destroy();
		}
	}
}

if !destroyed {
	targetx = target.x;
	targety = target.y;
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