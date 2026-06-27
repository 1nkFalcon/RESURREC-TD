// Inherit the parent event
event_inherited();

var _holeTiles = find_tiles_radius(round(tilex),round(tiley),10);

for (var _i = 0; _i < array_length(_holeTiles); _i++) {
	var _tower = _holeTiles[_i].attachedTower;
	if instance_exists(_tower) {
		_tower.boostDuration = 1;
		part_particles_create(global.ParticleSystem,_tower.anchorx,_tower.anchory,global.ParticleTypeStim,100)
	}
}

audio_play_sound(snd_spell_a,0,false,,,PITCH);

instance_destroy();