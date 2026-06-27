// Inherit the parent event
event_inherited();

maxCooldown = 30;

attackFunction = function() {
	if array_length(enemiesInRange) <= 0 return;
	if obj_game.energy_modify((boostDuration > 0) ? -1.5 : -0.5) {
		for (var _i = 0; _i < 3 && _i < array_length(enemiesInRange); _i++) {
			var _dir = point_direction(anchorx,anchory,enemiesInRange[_i].anchorx,enemiesInRange[_i].anchory)
			with instance_create_depth(anchorx,anchory, depth + (_dir < 180 ? 1 : -200),obj_dart) {
				direction = _dir;
				speed = 5;
				image_angle = _dir;
			}
		}
	}
	audio_play_sound(snd_tower_b,0,false,,,PITCH);
}

range = 12;