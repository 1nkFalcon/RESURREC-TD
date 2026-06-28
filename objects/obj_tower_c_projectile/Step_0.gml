if random(1) < 0.2 {
	part_particles_create(global.ParticleSystem,x+random_range(-8,8),y,global.ParticleTypeFire, 1);
}

x = lerp(startx,endx,1-lifespan);
y = lerp(starty,endy,1-lifespan) - 64 * curve(1-lifespan);
depth = lerp(startDepth,endDepth,1-lifespan) - 16;

part_particles_create(global.ParticleSystem,x,y,global.ParticleTypeFire, 2);

if lifespan == 0 {
	var _radius = 4;
	
	var _holeTiles = find_tiles_radius(targetTilex,targetTiley,_radius);
	for (var _i = 0; _i < array_length(_holeTiles); _i++) {
		var _tile = _holeTiles[_i];
		if _tile.tileType == 1 {
			with instance_create_depth(0,0,0,obj_hole) {
				x = _tile.x;
				y = _tile.y;
				depth = _tile.depth - 1;
			}
		}
	}
	audio_play_sound(snd_tower_c,0,false,,,PITCH);
	instance_destroy();
}

image_angle = point_direction(xprevious,yprevious,x,y);

lifespan -= 1/60;