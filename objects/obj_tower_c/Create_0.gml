// Inherit the parent event
event_inherited();

maxCooldown = 600;

damageRadius = 4;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_game.energy_modify(-2) {
		image_blend = c_white;
		var _holeTiles = [];
		var _radius = damageRadius;
		var _selection = irandom(array_length(enemiesInRange)-1)
		with enemiesInRange[_selection] {
			_holeTiles = find_tiles_radius(round(tilex),round(tiley),_radius);
		}
		for (var _i = 0; _i < array_length(_holeTiles); _i++) {
			var _tile = _holeTiles[_i];
			if _tile.tileType == 2 {
				with instance_create_depth(0,0,0,obj_hole) {
					x = _tile.x;
					y = _tile.y;
					depth = _tile.depth - 1;
				}
			}
		}
		audio_play_sound(snd_tower_c,0,false,,,PITCH);
	} else {
		image_blend = c_gray;
	}
}

range = 12;