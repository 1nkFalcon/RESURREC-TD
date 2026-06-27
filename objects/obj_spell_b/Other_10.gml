// Inherit the parent event
event_inherited();

var _holeTiles = find_tiles_radius(tilex,tiley,range-2);

for (var _i = 0; _i < array_length(_holeTiles); _i++) {
	var _tile = _holeTiles[_i];
	with instance_create_depth(0,0,0,obj_damagezone) {
		x = _tile.x;
		y = _tile.y;
		depth = _tile.depth - 1;
	}
}

audio_play_sound(snd_spell_b,0,false,,,PITCH);